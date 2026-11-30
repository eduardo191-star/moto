.class Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;
.super Landroid/os/Handler;
.source "EmergencyStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/emergency/EmergencyStateTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/os/Looper;)V
    .registers 3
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

    .line 278
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    .line 279
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 10

    .line 284
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const-string v2, "EmergencyStateTracker"

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 373
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    packed-switch v0, :pswitch_data_322

    goto/16 :goto_321

    .line 439
    :pswitch_11
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsWaitingForRadioOff(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p1

    if-eqz p1, :cond_321

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$misPowerOff(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p1

    if-eqz p1, :cond_321

    .line 440
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$munregisterForVoiceRegStateOrRatChanged(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    .line 441
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_321

    .line 442
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p0

    invoke-static {p1, v0, v5, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V

    goto/16 :goto_321

    .line 435
    :pswitch_3f
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mhandleNewRingingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/os/Message;)V

    goto/16 :goto_321

    .line 431
    :pswitch_46
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencySmsCallbackModeAndEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    goto/16 :goto_321

    .line 396
    :pswitch_4d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 397
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MSG_SET_EMERGENCY_CALLBACK_MODE_DONE for "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smemergencyTypeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 403
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v5, :cond_8b

    .line 404
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_321

    .line 405
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    goto/16 :goto_321

    .line 407
    :cond_8b
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_321

    .line 410
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_321

    .line 411
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 412
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencySmsCallbackMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    .line 414
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    if-eqz v2, :cond_d5

    if-eqz v0, :cond_d5

    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 415
    invoke-static {v2, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smisSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v2

    if-nez v2, :cond_d5

    .line 416
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 417
    iget-object v3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v3, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;)V

    .line 418
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v1, v0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V

    .line 420
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;)V

    goto/16 :goto_321

    .line 422
    :cond_d5
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 423
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p0

    invoke-static {p1, v0, v5, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V

    goto/16 :goto_321

    .line 355
    :pswitch_eb
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 356
    iget-object p1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MSG_EXIT_EMERGENCY_MODE_DONE for "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smemergencyTypeToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 357
    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 361
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v5, :cond_164

    .line 362
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetIsInEmergencyCall(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 363
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmOnEcmExitCompleteRunnable(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_135

    .line 364
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmOnEcmExitCompleteRunnable(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 365
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmOnEcmExitCompleteRunnable(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Ljava/lang/Runnable;)V

    .line 367
    :cond_135
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_321

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)I

    move-result p1

    if-ne p1, v5, :cond_321

    .line 369
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 370
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmWasEmergencyModeSetOnModem(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 371
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmHandler(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/os/Handler;

    move-result-object p0

    .line 372
    invoke-virtual {p0, v5, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 371
    invoke-virtual {p1, v5, p0}, Lcom/android/internal/telephony/Phone;->setEmergencyMode(ILandroid/os/Message;)V

    goto/16 :goto_321

    .line 375
    :cond_164
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_321

    .line 376
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_188

    .line 377
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 378
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p0

    invoke-static {p1, v0, v5, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V

    goto/16 :goto_321

    .line 380
    :cond_188
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_1b7

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)I

    move-result v0

    if-ne v0, v5, :cond_1b7

    .line 382
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 383
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmWasEmergencyModeSetOnModem(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 384
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmHandler(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/os/Handler;

    move-result-object p0

    .line 385
    invoke-virtual {p0, v5, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 384
    invoke-virtual {p1, v5, p0}, Lcom/android/internal/telephony/Phone;->setEmergencyMode(ILandroid/os/Message;)V

    goto/16 :goto_321

    .line 387
    :cond_1b7
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsEmergencySmsStartedDuringScbm(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_321

    .line 388
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v0, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmIsEmergencySmsStartedDuringScbm(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 389
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, v0, p1, v5, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;III)V

    goto/16 :goto_321

    .line 286
    :pswitch_1d3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 287
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    .line 288
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MSG_SET_EMERGENCY_MODE_DONE for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smemergencyTypeToString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 288
    invoke-static {v2, v6}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object v6, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_205

    .line 291
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/telephony/EmergencyRegistrationResult;

    invoke-static {v2, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmLastEmergencyRegistrationResult(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/telephony/EmergencyRegistrationResult;)V

    goto :goto_220

    .line 293
    :cond_205
    iget-object v6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v6, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmLastEmergencyRegistrationResult(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/telephony/EmergencyRegistrationResult;)V

    .line 294
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "LastEmergencyRegistrationResult not set. AsyncResult.exception: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    :goto_220
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 301
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {p1, v2, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mmaybeNotifyTransportChangeCompleted(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;IZ)V

    .line 303
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v5, :cond_251

    .line 304
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$msetIsInEmergencyCall(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 305
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    .line 312
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_321

    .line 313
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    goto/16 :goto_321

    .line 315
    :cond_251
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_321

    .line 316
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_2f7

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_2f7

    .line 317
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p1

    if-eqz p1, :cond_2ed

    .line 318
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smisSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result p1

    if-eqz p1, :cond_2ad

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result p1

    if-nez p1, :cond_28a

    goto :goto_2ad

    .line 332
    :cond_28a
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    .line 333
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 334
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencySmsCallbackMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    .line 335
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p0

    invoke-static {p1, v0, v5, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V

    goto :goto_321

    .line 321
    :cond_2ad
    :goto_2ad
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    .line 322
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v2, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;)V

    .line 323
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V

    .line 325
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v1, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;)V

    .line 326
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$smisSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result p1

    if-nez p1, :cond_321

    .line 327
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x50

    invoke-static {p1, v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V

    .line 329
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencySmsCallbackMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    goto :goto_321

    .line 339
    :cond_2ed
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    goto :goto_321

    .line 342
    :cond_2f7
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V

    .line 344
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p1

    if-eqz p1, :cond_321

    .line 345
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fputmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V

    .line 346
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mexitEmergencySmsCallbackMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    .line 347
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;->this$0:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z

    move-result p0

    invoke-static {p1, v0, v5, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->-$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V

    :cond_321
    :goto_321
    return-void

    :pswitch_data_322
    .packed-switch 0x1
        :pswitch_1d3
        :pswitch_eb
        :pswitch_4d
        :pswitch_46
        :pswitch_3f
        :pswitch_11
    .end packed-switch
.end method
