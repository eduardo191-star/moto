.class Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;
.super Landroid/os/Handler;
.source "MtkDataHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 271
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 276
    iget v0, p1, Landroid/os/Message;->what:I

    rem-int/lit8 v0, v0, 0xa

    .line 277
    .local v0, "phoneId":I
    iget v1, p1, Landroid/os/Message;->what:I

    sub-int/2addr v1, v0

    .line 278
    .local v1, "eventId":I
    const/4 v2, -0x1

    .line 279
    .local v2, "restCallingPhoneId":I
    const/4 v3, 0x0

    .line 281
    .local v3, "dsdaChanged":Z
    const-string v4, ", callingPhoneSize="

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_2b0

    .line 391
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unhandled message with number: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    goto/16 :goto_2ae

    .line 385
    :sswitch_2a
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/os/AsyncResult;

    .line 386
    .local v4, "ar":Landroid/os/AsyncResult;
    iget-object v5, v4, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_2ae

    iget-object v5, v4, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v5, :cond_2ae

    .line 387
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v5, v4, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$mupdateMobileDataUsage(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Landroid/os/AsyncResult;I)V

    goto/16 :goto_2ae

    .line 368
    .end local v4    # "ar":Landroid/os/AsyncResult;
    :sswitch_3d
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/os/AsyncResult;

    .line 369
    .restart local v4    # "ar":Landroid/os/AsyncResult;
    iget-object v7, v4, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v7, [Ljava/lang/String;

    .line 370
    .local v7, "callAdditionalInfo":[Ljava/lang/String;
    aget-object v8, v7, v5

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 371
    .local v8, "type":I
    const/4 v9, 0x4

    if-ne v8, v9, :cond_2ae

    .line 372
    aget-object v9, v7, v6

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 373
    .local v9, "mtCallRq":I
    iget-object v10, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v10}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmGwsdDualSimStatusArray(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Z

    move-result-object v10

    if-ne v9, v6, :cond_5d

    move v5, v6

    :cond_5d
    aput-boolean v5, v10, v0

    .line 374
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MT_CALL_RQ, phoneId= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", mtCallRq = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", mGwsdDualSimStatus = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmGwsdDualSimStatusArray(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Z

    move-result-object v6

    aget-boolean v6, v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 377
    .end local v9    # "mtCallRq":I
    goto/16 :goto_2ae

    .line 380
    .end local v4    # "ar":Landroid/os/AsyncResult;
    .end local v7    # "callAdditionalInfo":[Ljava/lang/String;
    .end local v8    # "type":I
    :sswitch_93
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getCallState()I

    move-result v4

    if-ne v4, v6, :cond_2ae

    .line 381
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v4, v0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$monVoiceCallEvent(Lcom/mediatek/internal/telephony/data/MtkDataHelper;IZ)V

    goto/16 :goto_2ae

    .line 326
    :sswitch_a2
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/os/AsyncResult;

    .line 327
    .restart local v4    # "ar":Landroid/os/AsyncResult;
    if-eqz v4, :cond_b9

    iget-object v7, v4, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v7, :cond_b9

    .line 328
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    iget-object v8, v4, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmCurrentDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V

    .line 333
    :cond_b9
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCurrentDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$mcalculateDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)I

    move-result v7

    const/16 v8, 0x5a

    if-nez v7, :cond_da

    .line 334
    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->hasMessages(I)Z

    move-result v5

    if-nez v5, :cond_2ae

    .line 335
    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x3e8

    invoke-virtual {p0, v5, v6, v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto/16 :goto_2ae

    .line 340
    :cond_da
    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->hasMessages(I)Z

    move-result v7

    if-eqz v7, :cond_e3

    .line 341
    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->removeMessages(I)V

    .line 346
    .end local v4    # "ar":Landroid/os/AsyncResult;
    :cond_e3
    :sswitch_e3
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v4

    .line 347
    .local v4, "dsdaMode":I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCurrentDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V

    .line 348
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v7

    if-eq v4, v7, :cond_fd

    move v5, v6

    :cond_fd
    move v3, v5

    .line 349
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mDsdaMode="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " changed="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 351
    if-eqz v3, :cond_2ae

    .line 353
    invoke-static {}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->getInstance()Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;

    move-result-object v5

    .line 354
    .local v5, "mSmartDataSwitchAssistant":Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    if-eqz v5, :cond_12f

    .line 355
    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;->onDsdaStateChanged()V

    .line 357
    :cond_12f
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getCallState()I

    move-result v7

    if-ne v7, v6, :cond_157

    .line 358
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_138
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmPhoneNum(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I

    move-result v7

    if-ge v6, v7, :cond_157

    .line 359
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmPhones(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Lcom/android/internal/telephony/Phone;

    move-result-object v7

    aget-object v7, v7, v6

    .line 360
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v7

    check-cast v7, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 361
    .local v7, "dnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-nez v7, :cond_151

    goto :goto_154

    .line 362
    :cond_151
    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->onDsdaStateChanged()V

    .line 358
    .end local v7    # "dnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    :goto_154
    add-int/lit8 v6, v6, 0x1

    goto :goto_138

    .line 365
    .end local v5    # "mSmartDataSwitchAssistant":Lcom/mediatek/internal/telephony/datasub/SmartDataSwitchAssistant;
    .end local v6    # "i":I
    :cond_157
    goto/16 :goto_2ae

    .line 297
    .end local v4    # "dsdaMode":I
    :sswitch_159
    const-string v5, "Got \'no CS calls after SRVCC\' notification, tunnel it to VOICE_CALL_END"

    invoke-static {v5}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 298
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    sget-object v7, Lcom/android/internal/telephony/Call$SrvccState;->NONE:Lcom/android/internal/telephony/Call$SrvccState;

    invoke-static {v5, v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Lcom/android/internal/telephony/Call$SrvccState;)V

    .line 299
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->getInstance()Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;

    move-result-object v5

    .line 300
    .local v5, "phoneSwitcher":Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;
    if-eqz v5, :cond_170

    .line 301
    const/16 v7, 0x6d

    invoke-virtual {v5, v7}, Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;->sendEmptyMessage(I)Z

    .line 304
    :cond_170
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v8, Ljava/lang/Integer;

    invoke-direct {v8, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 305
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Voice Call Ended(no cs), phoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v7

    .line 306
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 305
    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 307
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v4, v0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$monVoiceCallEvent(Lcom/mediatek/internal/telephony/data/MtkDataHelper;IZ)V

    .line 308
    goto/16 :goto_2ae

    .line 310
    .end local v5    # "phoneSwitcher":Lcom/mediatek/internal/telephony/data/MtkPhoneSwitcher;
    :sswitch_1ad
    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Landroid/os/AsyncResult;

    .line 311
    .local v5, "ar":Landroid/os/AsyncResult;
    if-eqz v5, :cond_1c1

    iget-object v7, v5, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v7, :cond_1c1

    .line 312
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    iget-object v8, v5, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v8, Lcom/android/internal/telephony/Call$SrvccState;

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Lcom/android/internal/telephony/Call$SrvccState;)V

    goto :goto_1c8

    .line 314
    :cond_1c1
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    sget-object v8, Lcom/android/internal/telephony/Call$SrvccState;->NONE:Lcom/android/internal/telephony/Call$SrvccState;

    invoke-static {v7, v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Lcom/android/internal/telephony/Call$SrvccState;)V

    .line 316
    :goto_1c8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mSrvccState = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Lcom/android/internal/telephony/Call$SrvccState;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 317
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$misInSRVCC(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Z

    move-result v7

    if-nez v7, :cond_2ae

    .line 318
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v8, Ljava/lang/Integer;

    invoke-direct {v8, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 319
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Voice Call Ended, phoneId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v7

    .line 320
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 319
    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 321
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v4, v0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$monVoiceCallEvent(Lcom/mediatek/internal/telephony/data/MtkDataHelper;IZ)V

    goto/16 :goto_2ae

    .line 290
    .end local v5    # "ar":Landroid/os/AsyncResult;
    :sswitch_229
    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v6

    new-instance v7, Ljava/lang/Integer;

    invoke-direct {v7, v0}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 291
    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Voice Call Started, phoneId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", mSrvccState="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v7}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Lcom/android/internal/telephony/Call$SrvccState;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;

    move-result-object v6

    .line 293
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 292
    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 294
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v4, v0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$monVoiceCallEvent(Lcom/mediatek/internal/telephony/data/MtkDataHelper;IZ)V

    .line 295
    goto :goto_2ae

    .line 283
    :sswitch_282
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_PHONE"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "_RADIO_UNAVAILABLE"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 284
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    const/16 v6, 0x1a4

    invoke-static {v4, v6}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fputmDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V

    .line 285
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->-$$Nest$fgetmGwsdDualSimStatusArray(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Z

    move-result-object v4

    aput-boolean v5, v4, v0

    .line 286
    nop

    .line 394
    :cond_2ae
    :goto_2ae
    return-void

    nop

    :sswitch_data_2b0
    .sparse-switch
        0xa -> :sswitch_282
        0x14 -> :sswitch_229
        0x1e -> :sswitch_1ad
        0x28 -> :sswitch_159
        0x32 -> :sswitch_a2
        0x3c -> :sswitch_93
        0x46 -> :sswitch_3d
        0x50 -> :sswitch_2a
        0x5a -> :sswitch_e3
    .end sparse-switch
.end method
