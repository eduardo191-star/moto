.class Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;
.super Landroid/os/Handler;
.source "MtkServiceStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkHandler"
.end annotation


# instance fields
.field private blacklist pending:Z

.field private blacklist polling:Z

.field private blacklist stop:Z

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Landroid/os/Looper;)V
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

    .line 277
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 278
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 279
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->stop:Z

    .line 280
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->polling:Z

    .line 281
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->pending:Z

    .line 282
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 29
    .param p1, "msg"    # Landroid/os/Message;

    .line 286
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0x7a

    const-string v4, "Turbo stop due to wrong object"

    const/16 v5, 0x13

    const/16 v6, 0xa

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    sparse-switch v2, :sswitch_data_5da

    .line 612
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Should not be here msg.what="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    goto/16 :goto_5d8

    .line 527
    :sswitch_30
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    .line 531
    .local v2, "ar":Landroid/os/AsyncResult;
    iget-object v3, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_9d

    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v3, :cond_9d

    .line 532
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v4, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Landroid/telephony/SignalStrength;

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fputturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Landroid/telephony/SignalStrength;)V

    .line 533
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/SignalStrength;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCarrierConfig:Landroid/os/PersistableBundle;
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/PersistableBundle;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v3, v4, v5}, Landroid/telephony/SignalStrength;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    .line 535
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifySignalStrength level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/SignalStrength;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " raw:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/SignalStrength;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 537
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/SignalStrength;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyMtkSignalStrength(Landroid/telephony/SignalStrength;)V

    goto/16 :goto_5d8

    .line 539
    :cond_9d
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSignalStrengthResult() Exception from RIL : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 541
    goto/16 :goto_5d8

    .line 329
    .end local v2    # "ar":Landroid/os/AsyncResult;
    :sswitch_b9
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 330
    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/NetworkRegistrationManager;

    .line 331
    invoke-virtual {v2}, Lcom/android/internal/telephony/NetworkRegistrationManager;->isServiceConnected()Z

    move-result v2

    .line 332
    .local v2, "connected":Z
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_RECHECK_NRM_STATUS connected="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 334
    const/16 v3, 0x7b

    if-eqz v2, :cond_f6

    .line 336
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/internal/telephony/ServiceStateTracker;->sendEmptyMessage(I)Z

    goto/16 :goto_5d8

    .line 338
    :cond_f6
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    const-wide/16 v5, 0x3e8

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 340
    goto/16 :goto_5d8

    .line 550
    .end local v2    # "connected":Z
    :sswitch_103
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;

    .line 551
    .local v2, "mtkplmn":Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1800(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v3

    .line 552
    .local v3, "subId":I
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 553
    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1900(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/NetworkRegistrationManager;

    .line 554
    invoke-virtual {v4}, Lcom/android/internal/telephony/NetworkRegistrationManager;->isServiceConnected()Z

    move-result v4

    .line 555
    .local v4, "connected":Z
    if-eqz v4, :cond_17f

    .line 556
    if-nez v2, :cond_12d

    .line 557
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v6, "EVENT_UPDATE_PLMN should not be happened here"

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 558
    return-void

    .line 559
    :cond_12d
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isTurboSSAlive()Z

    move-result v5

    if-eqz v5, :cond_145

    iget-boolean v5, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showPlmn:Z

    if-nez v5, :cond_145

    iget-boolean v5, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showSpn:Z

    if-nez v5, :cond_145

    .line 560
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v6, "updateTurboPLMN comes after connected, skip"

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 561
    return-void

    .line 563
    :cond_145
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MtkHandler: EVENT_UPDATE_PLMN "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 564
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v5

    if-eqz v5, :cond_17e

    .line 565
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v5

    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-boolean v7, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showPlmn:Z

    iget-object v8, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->plmn:Ljava/lang/String;

    iget-boolean v9, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showSpn:Z

    iget-object v10, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->spn:Ljava/lang/String;

    .line 566
    # invokes: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    invoke-static {v6, v7, v8, v9, v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 565
    invoke-virtual {v5, v3, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setCarrierName(ILjava/lang/String;)V

    .line 569
    :cond_17e
    return-void

    .line 572
    :cond_17f
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_5d8

    .line 574
    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v6

    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v6

    if-nez v6, :cond_19d

    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v6

    .line 575
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getVoiceRoaming()Z

    move-result v6

    if-eqz v6, :cond_1b5

    :cond_19d
    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v6

    .line 576
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v6

    if-nez v6, :cond_249

    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v6

    .line 577
    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v6

    if-nez v6, :cond_249

    .line 578
    :cond_1b5
    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v6

    invoke-virtual {v6}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v6

    .line 579
    .local v6, "display_type":I
    const/4 v7, 0x0

    .line 580
    .local v7, "displayNetworkType":I
    const/16 v10, 0xd

    if-eq v6, v10, :cond_1c6

    if-ne v6, v5, :cond_1df

    :cond_1c6
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v5

    .line 582
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getNrState()I

    move-result v5

    if-eqz v5, :cond_1df

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v5

    .line 583
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getNrState()I

    move-result v5

    if-eq v5, v9, :cond_1df

    .line 584
    const/4 v7, 0x3

    .line 586
    :cond_1df
    new-instance v5, Landroid/telephony/TelephonyDisplayInfo;

    invoke-direct {v5, v6, v7}, Landroid/telephony/TelephonyDisplayInfo;-><init>(II)V

    .line 588
    .local v5, "displayInfo":Landroid/telephony/TelephonyDisplayInfo;
    iget-object v10, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "updateTurboPLMN turboSS="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v12}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " displayInfo="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 589
    iget-object v10, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-static {v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v10

    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v12, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v12}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v12

    .line 591
    invoke-virtual {v12}, Landroid/telephony/ServiceState;->getOperatorAlpha()Ljava/lang/String;

    move-result-object v12

    .line 590
    const-string v13, ""

    # invokes: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    invoke-static {v11, v9, v12, v8, v13}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 589
    invoke-virtual {v10, v3, v8}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setCarrierName(ILjava/lang/String;)V

    .line 592
    iget-object v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v8}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyMtkServiceStateChanged(Landroid/telephony/ServiceState;)V

    .line 593
    iget-object v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v8}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v8, v5}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V

    .line 594
    .end local v5    # "displayInfo":Landroid/telephony/TelephonyDisplayInfo;
    .end local v6    # "display_type":I
    .end local v7    # "displayNetworkType":I
    goto/16 :goto_5d8

    .line 599
    :cond_249
    iget-object v5, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->plmn:Ljava/lang/String;

    if-nez v5, :cond_259

    iget-object v5, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->spn:Ljava/lang/String;

    if-nez v5, :cond_259

    .line 600
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v6, "it\'s updateTurboPLMN when turboSS is OOS, skip"

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->logv(Ljava/lang/String;)V

    .line 601
    return-void

    .line 603
    :cond_259
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "update aosp PLMN mtkplmn="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 604
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v5

    iget-object v6, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-boolean v7, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showPlmn:Z

    iget-object v8, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->plmn:Ljava/lang/String;

    iget-boolean v9, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->showSpn:Z

    iget-object v10, v2, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;->spn:Ljava/lang/String;

    .line 605
    # invokes: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    invoke-static {v6, v7, v8, v9, v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$2600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 604
    invoke-virtual {v5, v3, v6}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setCarrierName(ILjava/lang/String;)V

    goto/16 :goto_5d8

    .line 289
    .end local v2    # "mtkplmn":Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;
    .end local v3    # "subId":I
    .end local v4    # "connected":Z
    :sswitch_28e
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v2

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v4, v7, v5}, Lcom/android/internal/telephony/CommandsInterface;->registerForNetworkStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    goto/16 :goto_50d

    .line 344
    :sswitch_2a0
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    .line 345
    .local v2, "ar":Landroid/os/AsyncResult;
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    instance-of v3, v3, [Ljava/lang/String;

    if-eqz v3, :cond_2c5

    .line 346
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [Ljava/lang/String;

    .line 347
    .local v3, "opNames":[Ljava/lang/String;
    if-eqz v3, :cond_2c3

    array-length v4, v3

    const/4 v5, 0x3

    if-lt v4, v5, :cond_2c3

    .line 348
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v4

    aget-object v5, v3, v8

    aget-object v6, v3, v9

    aget-object v7, v3, v7

    invoke-virtual {v4, v5, v6, v7}, Landroid/telephony/ServiceState;->setOperatorName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    .end local v3    # "opNames":[Ljava/lang/String;
    :cond_2c3
    goto/16 :goto_5d8

    .line 351
    :cond_2c5
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v4, "Turbo EVENT OPERATOR wrong object"

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 353
    goto/16 :goto_5d8

    .line 435
    .end local v2    # "ar":Landroid/os/AsyncResult;
    :sswitch_2ce
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    .line 436
    .restart local v2    # "ar":Landroid/os/AsyncResult;
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    .line 437
    .local v3, "result":Ljava/lang/Object;
    iget-object v8, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v8, :cond_3e0

    if-eqz v3, :cond_3e0

    instance-of v8, v3, Landroid/hardware/radio/V1_5/RegStateResult;

    if-nez v8, :cond_2e8

    instance-of v8, v3, Landroid/hardware/radio/V1_6/RegStateResult;

    if-nez v8, :cond_2e8

    instance-of v8, v3, Landroid/hardware/radio/network/RegStateResult;

    if-nez v8, :cond_2e8

    goto/16 :goto_3e0

    .line 444
    :cond_2e8
    const/4 v4, 0x0

    .line 445
    .local v4, "networkType":I
    const/4 v8, 0x1

    .line 446
    .local v8, "regState":I
    const/4 v10, 0x0

    .line 447
    .local v10, "reasonForDenial":I
    const/4 v11, 0x0

    .line 448
    .local v11, "isEndcAvailable":Z
    const/4 v12, 0x0

    .line 449
    .local v12, "isNrAvailable":Z
    const/4 v13, 0x0

    .line 450
    .local v13, "isDcNrRestricted":Z
    instance-of v14, v3, Landroid/hardware/radio/V1_5/RegStateResult;

    if-eqz v14, :cond_321

    .line 451
    move-object v6, v3

    check-cast v6, Landroid/hardware/radio/V1_5/RegStateResult;

    .line 453
    .local v6, "dataRegState":Landroid/hardware/radio/V1_5/RegStateResult;
    iget v14, v6, Landroid/hardware/radio/V1_5/RegStateResult;->rat:I

    invoke-static {v14}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 454
    iget v8, v6, Landroid/hardware/radio/V1_5/RegStateResult;->regState:I

    .line 455
    iget v10, v6, Landroid/hardware/radio/V1_5/RegStateResult;->reasonForDenial:I

    .line 456
    iget-object v14, v6, Landroid/hardware/radio/V1_5/RegStateResult;->accessTechnologySpecificInfo:Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo;

    invoke-virtual {v14}, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo;->getDiscriminator()B

    move-result v14

    if-ne v14, v7, :cond_319

    .line 460
    iget-object v7, v6, Landroid/hardware/radio/V1_5/RegStateResult;->accessTechnologySpecificInfo:Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo;

    .line 461
    invoke-virtual {v7}, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo;->eutranInfo()Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;

    move-result-object v7

    .line 462
    .local v7, "eutranInfo":Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v13, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isDcNrRestricted:Z

    .line 463
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v12, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isNrAvailable:Z

    .line 464
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v11, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isEndcAvailable:Z

    .line 466
    .end local v6    # "dataRegState":Landroid/hardware/radio/V1_5/RegStateResult;
    .end local v7    # "eutranInfo":Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;
    :cond_319
    move v6, v10

    move v7, v11

    move/from16 v25, v12

    move/from16 v26, v13

    goto/16 :goto_39b

    :cond_321
    instance-of v14, v3, Landroid/hardware/radio/V1_6/RegStateResult;

    if-eqz v14, :cond_34d

    .line 467
    move-object v6, v3

    check-cast v6, Landroid/hardware/radio/V1_6/RegStateResult;

    .line 469
    .local v6, "dataRegState":Landroid/hardware/radio/V1_6/RegStateResult;
    iget v14, v6, Landroid/hardware/radio/V1_6/RegStateResult;->rat:I

    invoke-static {v14}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 470
    iget v8, v6, Landroid/hardware/radio/V1_6/RegStateResult;->regState:I

    .line 471
    iget v10, v6, Landroid/hardware/radio/V1_6/RegStateResult;->reasonForDenial:I

    .line 472
    iget-object v14, v6, Landroid/hardware/radio/V1_6/RegStateResult;->accessTechnologySpecificInfo:Landroid/hardware/radio/V1_6/RegStateResult$AccessTechnologySpecificInfo;

    invoke-virtual {v14}, Landroid/hardware/radio/V1_6/RegStateResult$AccessTechnologySpecificInfo;->getDiscriminator()B

    move-result v14

    if-ne v14, v7, :cond_395

    .line 476
    iget-object v7, v6, Landroid/hardware/radio/V1_6/RegStateResult;->accessTechnologySpecificInfo:Landroid/hardware/radio/V1_6/RegStateResult$AccessTechnologySpecificInfo;

    .line 477
    invoke-virtual {v7}, Landroid/hardware/radio/V1_6/RegStateResult$AccessTechnologySpecificInfo;->eutranInfo()Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;

    move-result-object v7

    .line 478
    .restart local v7    # "eutranInfo":Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v13, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isDcNrRestricted:Z

    .line 479
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v12, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isNrAvailable:Z

    .line 480
    iget-object v14, v7, Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/V1_4/NrIndicators;

    iget-boolean v11, v14, Landroid/hardware/radio/V1_4/NrIndicators;->isEndcAvailable:Z

    goto :goto_395

    .line 482
    .end local v6    # "dataRegState":Landroid/hardware/radio/V1_6/RegStateResult;
    .end local v7    # "eutranInfo":Landroid/hardware/radio/V1_5/RegStateResult$AccessTechnologySpecificInfo$EutranRegistrationInfo;
    :cond_34d
    instance-of v14, v3, Landroid/hardware/radio/network/RegStateResult;

    if-eqz v14, :cond_395

    .line 483
    move-object v14, v3

    check-cast v14, Landroid/hardware/radio/network/RegStateResult;

    .line 485
    .local v14, "dataRegState":Landroid/hardware/radio/network/RegStateResult;
    iget v15, v14, Landroid/hardware/radio/network/RegStateResult;->rat:I

    invoke-static {v15}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 486
    iget v15, v14, Landroid/hardware/radio/network/RegStateResult;->regState:I

    if-lt v15, v6, :cond_362

    iget v15, v14, Landroid/hardware/radio/network/RegStateResult;->regState:I

    sub-int/2addr v15, v6

    goto :goto_364

    :cond_362
    iget v15, v14, Landroid/hardware/radio/network/RegStateResult;->regState:I

    :goto_364
    move v8, v15

    .line 487
    iget v10, v14, Landroid/hardware/radio/network/RegStateResult;->reasonForDenial:I

    .line 488
    iget-object v6, v14, Landroid/hardware/radio/network/RegStateResult;->accessTechnologySpecificInfo:Landroid/hardware/radio/network/AccessTechnologySpecificInfo;

    .line 490
    .local v6, "info":Landroid/hardware/radio/network/AccessTechnologySpecificInfo;
    invoke-virtual {v6}, Landroid/hardware/radio/network/AccessTechnologySpecificInfo;->getTag()I

    move-result v15

    if-ne v15, v7, :cond_38e

    .line 492
    invoke-virtual {v6}, Landroid/hardware/radio/network/AccessTechnologySpecificInfo;->getEutranInfo()Landroid/hardware/radio/network/EutranRegistrationInfo;

    move-result-object v7

    iget-object v7, v7, Landroid/hardware/radio/network/EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/network/NrIndicators;

    iget-boolean v13, v7, Landroid/hardware/radio/network/NrIndicators;->isDcNrRestricted:Z

    .line 493
    invoke-virtual {v6}, Landroid/hardware/radio/network/AccessTechnologySpecificInfo;->getEutranInfo()Landroid/hardware/radio/network/EutranRegistrationInfo;

    move-result-object v7

    iget-object v7, v7, Landroid/hardware/radio/network/EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/network/NrIndicators;

    iget-boolean v12, v7, Landroid/hardware/radio/network/NrIndicators;->isNrAvailable:Z

    .line 494
    invoke-virtual {v6}, Landroid/hardware/radio/network/AccessTechnologySpecificInfo;->getEutranInfo()Landroid/hardware/radio/network/EutranRegistrationInfo;

    move-result-object v7

    iget-object v7, v7, Landroid/hardware/radio/network/EutranRegistrationInfo;->nrIndicators:Landroid/hardware/radio/network/NrIndicators;

    iget-boolean v11, v7, Landroid/hardware/radio/network/NrIndicators;->isEndcAvailable:Z

    move v6, v10

    move v7, v11

    move/from16 v25, v12

    move/from16 v26, v13

    goto :goto_39b

    .line 490
    :cond_38e
    move v6, v10

    move v7, v11

    move/from16 v25, v12

    move/from16 v26, v13

    goto :goto_39b

    .line 482
    .end local v6    # "info":Landroid/hardware/radio/network/AccessTechnologySpecificInfo;
    .end local v14    # "dataRegState":Landroid/hardware/radio/network/RegStateResult;
    :cond_395
    :goto_395
    move v6, v10

    move v7, v11

    move/from16 v25, v12

    move/from16 v26, v13

    .line 498
    .end local v10    # "reasonForDenial":I
    .end local v11    # "isEndcAvailable":Z
    .end local v12    # "isNrAvailable":Z
    .end local v13    # "isDcNrRestricted":Z
    .local v6, "reasonForDenial":I
    .local v7, "isEndcAvailable":Z
    .local v25, "isNrAvailable":Z
    .local v26, "isDcNrRestricted":Z
    :goto_39b
    if-ne v4, v5, :cond_39f

    .line 499
    const/16 v4, 0xd

    .line 501
    :cond_39f
    new-instance v5, Landroid/telephony/NetworkRegistrationInfo;

    new-instance v15, Landroid/telephony/LteVopsSupportInfo;

    invoke-direct {v15, v9, v9}, Landroid/telephony/LteVopsSupportInfo;-><init>(II)V

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, ""

    const/16 v20, 0x10

    move-object v10, v5

    move v13, v8

    move v14, v4

    move-object v9, v15

    move v15, v6

    move/from16 v21, v26

    move/from16 v22, v25

    move/from16 v23, v7

    move-object/from16 v24, v9

    invoke-direct/range {v10 .. v24}, Landroid/telephony/NetworkRegistrationInfo;-><init>(IIIIIZLjava/util/List;Landroid/telephony/CellIdentity;Ljava/lang/String;IZZZLandroid/telephony/VopsSupportInfo;)V

    .line 518
    .local v5, "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v5}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v9

    .line 519
    .local v9, "registrationState":I
    iget-object v10, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # invokes: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I
    invoke-static {v10, v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;I)I

    move-result v10

    .line 520
    .local v10, "serviceState":I
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/telephony/ServiceState;->setDataRegState(I)V

    .line 521
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    invoke-virtual {v11, v5}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 522
    goto/16 :goto_5d8

    .line 441
    .end local v4    # "networkType":I
    .end local v5    # "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    .end local v6    # "reasonForDenial":I
    .end local v7    # "isEndcAvailable":Z
    .end local v8    # "regState":I
    .end local v9    # "registrationState":I
    .end local v10    # "serviceState":I
    .end local v25    # "isNrAvailable":Z
    .end local v26    # "isDcNrRestricted":Z
    :cond_3e0
    :goto_3e0
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v5, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 442
    return-void

    .line 356
    .end local v2    # "ar":Landroid/os/AsyncResult;
    .end local v3    # "result":Ljava/lang/Object;
    :sswitch_3e6
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/AsyncResult;

    .line 357
    .restart local v2    # "ar":Landroid/os/AsyncResult;
    iget-object v7, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    .line 358
    .local v7, "result":Ljava/lang/Object;
    iget-object v10, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v10, :cond_505

    if-eqz v7, :cond_505

    instance-of v10, v7, Landroid/hardware/radio/V1_5/RegStateResult;

    if-nez v10, :cond_400

    instance-of v10, v7, Landroid/hardware/radio/V1_6/RegStateResult;

    if-nez v10, :cond_400

    instance-of v10, v7, Landroid/hardware/radio/network/RegStateResult;

    if-nez v10, :cond_400

    goto/16 :goto_505

    .line 366
    :cond_400
    const/4 v4, 0x0

    .line 367
    .restart local v4    # "networkType":I
    const/4 v10, 0x1

    .line 368
    .local v10, "regState":I
    const/4 v11, 0x0

    .line 369
    .local v11, "reasonForDenial":I
    instance-of v12, v7, Landroid/hardware/radio/V1_5/RegStateResult;

    if-eqz v12, :cond_418

    .line 370
    move-object v6, v7

    check-cast v6, Landroid/hardware/radio/V1_5/RegStateResult;

    .line 372
    .local v6, "voiceRegState":Landroid/hardware/radio/V1_5/RegStateResult;
    iget v12, v6, Landroid/hardware/radio/V1_5/RegStateResult;->rat:I

    invoke-static {v12}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 373
    iget v10, v6, Landroid/hardware/radio/V1_5/RegStateResult;->regState:I

    .line 374
    iget v11, v6, Landroid/hardware/radio/V1_5/RegStateResult;->reasonForDenial:I

    .line 375
    .end local v6    # "voiceRegState":Landroid/hardware/radio/V1_5/RegStateResult;
    move v6, v10

    move/from16 v24, v11

    goto :goto_44b

    :cond_418
    instance-of v12, v7, Landroid/hardware/radio/V1_6/RegStateResult;

    if-eqz v12, :cond_42a

    .line 376
    move-object v6, v7

    check-cast v6, Landroid/hardware/radio/V1_6/RegStateResult;

    .line 378
    .local v6, "voiceRegState":Landroid/hardware/radio/V1_6/RegStateResult;
    iget v12, v6, Landroid/hardware/radio/V1_6/RegStateResult;->rat:I

    invoke-static {v12}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 379
    iget v10, v6, Landroid/hardware/radio/V1_6/RegStateResult;->regState:I

    .line 380
    iget v11, v6, Landroid/hardware/radio/V1_6/RegStateResult;->reasonForDenial:I

    .end local v6    # "voiceRegState":Landroid/hardware/radio/V1_6/RegStateResult;
    goto :goto_448

    .line 381
    :cond_42a
    instance-of v12, v7, Landroid/hardware/radio/network/RegStateResult;

    if-eqz v12, :cond_448

    .line 382
    move-object v12, v7

    check-cast v12, Landroid/hardware/radio/network/RegStateResult;

    .line 384
    .local v12, "voiceRegState":Landroid/hardware/radio/network/RegStateResult;
    iget v13, v12, Landroid/hardware/radio/network/RegStateResult;->rat:I

    invoke-static {v13}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4

    .line 385
    iget v13, v12, Landroid/hardware/radio/network/RegStateResult;->regState:I

    if-lt v13, v6, :cond_43f

    iget v13, v12, Landroid/hardware/radio/network/RegStateResult;->regState:I

    sub-int/2addr v13, v6

    goto :goto_441

    :cond_43f
    iget v13, v12, Landroid/hardware/radio/network/RegStateResult;->regState:I

    :goto_441
    move v10, v13

    .line 386
    iget v11, v12, Landroid/hardware/radio/network/RegStateResult;->reasonForDenial:I

    move v6, v10

    move/from16 v24, v11

    goto :goto_44b

    .line 381
    .end local v12    # "voiceRegState":Landroid/hardware/radio/network/RegStateResult;
    :cond_448
    :goto_448
    move v6, v10

    move/from16 v24, v11

    .line 389
    .end local v10    # "regState":I
    .end local v11    # "reasonForDenial":I
    .local v6, "regState":I
    .local v24, "reasonForDenial":I
    :goto_44b
    if-ne v4, v5, :cond_44f

    .line 390
    const/16 v4, 0xd

    .line 392
    :cond_44f
    new-instance v5, Landroid/telephony/NetworkRegistrationInfo;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, ""

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v10, v5

    move v13, v6

    move v14, v4

    move/from16 v15, v24

    invoke-direct/range {v10 .. v23}, Landroid/telephony/NetworkRegistrationInfo;-><init>(IIIIIZLjava/util/List;Landroid/telephony/CellIdentity;Ljava/lang/String;ZIII)V

    .line 406
    .restart local v5    # "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v5}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v10

    .line 407
    .local v10, "registrationState":I
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    iget-object v12, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # invokes: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I
    invoke-static {v12, v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;I)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/telephony/ServiceState;->setVoiceRegState(I)V

    .line 408
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    invoke-virtual {v11, v5}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 410
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    invoke-virtual {v11}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v11

    if-nez v11, :cond_49f

    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    .line 411
    invoke-virtual {v11}, Landroid/telephony/ServiceState;->getVoiceRoaming()Z

    move-result v11

    if-eqz v11, :cond_4b7

    :cond_49f
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    .line 412
    invoke-virtual {v11}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v11

    if-nez v11, :cond_4f2

    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v11

    .line 413
    invoke-virtual {v11}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v11

    if-nez v11, :cond_4f2

    .line 415
    :cond_4b7
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v11

    invoke-static {v11}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v11

    if-eqz v11, :cond_4cc

    .line 416
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$mupdateTurboPLMN(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)V

    .line 419
    :cond_4cc
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v12, "MtkHandler: stop MTK turbo."

    invoke-virtual {v11, v12}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 420
    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->stop:Z

    .line 421
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$1400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v9

    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v11}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v11

    invoke-interface {v9, v11}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForNetworkStateChanged(Landroid/os/Handler;)V

    .line 422
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;

    move-result-object v9

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v9

    if-nez v9, :cond_4f2

    .line 424
    iput-boolean v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->pending:Z

    .line 426
    :cond_4f2
    iput-boolean v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->polling:Z

    .line 428
    iget-boolean v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->pending:Z

    if-eqz v9, :cond_5d8

    .line 429
    iput-boolean v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->pending:Z

    .line 430
    iget-object v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v8}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_5d8

    .line 362
    .end local v4    # "networkType":I
    .end local v5    # "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    .end local v6    # "regState":I
    .end local v10    # "registrationState":I
    .end local v24    # "reasonForDenial":I
    :cond_505
    :goto_505
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 363
    iput-boolean v8, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->polling:Z

    .line 364
    return-void

    .line 293
    .end local v2    # "ar":Landroid/os/AsyncResult;
    .end local v7    # "result":Ljava/lang/Object;
    :goto_50d
    :sswitch_50d
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 294
    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;
    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/NetworkRegistrationManager;

    .line 295
    invoke-virtual {v2}, Lcom/android/internal/telephony/NetworkRegistrationManager;->isServiceConnected()Z

    move-result v2

    .line 296
    .local v2, "connected":Z
    if-nez v2, :cond_5bb

    iget-boolean v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->stop:Z

    if-eqz v4, :cond_525

    goto/16 :goto_5bb

    .line 302
    :cond_525
    iget v4, v1, Landroid/os/Message;->what:I

    const/16 v5, 0x78

    if-ne v4, v5, :cond_533

    .line 303
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v4, "MtkHandler: EVENT_RIL_READY"

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_54d

    .line 304
    :cond_533
    iget v4, v1, Landroid/os/Message;->what:I

    if-ne v4, v3, :cond_53f

    .line 305
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v4, "MtkHandler: EVENT_RESTART_TURBO"

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_54d

    .line 307
    :cond_53f
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v4, "MtkHandler: EVENT_NETWORK_STATE_CHANGED"

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 308
    iget-boolean v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->polling:Z

    if-ne v3, v9, :cond_54d

    .line 309
    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->pending:Z

    .line 310
    return-void

    .line 313
    :cond_54d
    :goto_54d
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v3

    if-eq v3, v9, :cond_55b

    goto/16 :goto_5d8

    .line 315
    :cond_55b
    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->polling:Z

    .line 316
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    .line 317
    const/4 v6, 0x7

    invoke-virtual {v4, v6, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 316
    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getOperator(Landroid/os/Message;)V

    .line 319
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    .line 320
    const/4 v6, 0x5

    invoke-virtual {v4, v6, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 319
    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getDataRegistrationState(Landroid/os/Message;)V

    .line 322
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$800(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    .line 323
    const/4 v6, 0x4

    invoke-virtual {v4, v6, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 322
    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getVoiceRegistrationState(Landroid/os/Message;)V

    .line 325
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$900(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    const/16 v5, 0x7c

    invoke-virtual {v4, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getSignalStrength(Landroid/os/Message;)V

    .line 326
    goto :goto_5d8

    .line 297
    :cond_5bb
    :goto_5bb
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    const-string v4, "MtkHandler: stop MTK turbo"

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 298
    iget-boolean v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->stop:Z

    if-nez v3, :cond_5c8

    iput-boolean v9, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->stop:Z

    .line 299
    :cond_5c8
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    # getter for: Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;
    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->access$400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->-$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForNetworkStateChanged(Landroid/os/Handler;)V

    .line 300
    return-void

    .line 614
    .end local v2    # "connected":Z
    :cond_5d8
    :goto_5d8
    return-void

    nop

    :sswitch_data_5da
    .sparse-switch
        0x2 -> :sswitch_50d
        0x4 -> :sswitch_3e6
        0x5 -> :sswitch_2ce
        0x7 -> :sswitch_2a0
        0x78 -> :sswitch_28e
        0x79 -> :sswitch_103
        0x7a -> :sswitch_50d
        0x7b -> :sswitch_b9
        0x7c -> :sswitch_30
    .end sparse-switch
.end method
