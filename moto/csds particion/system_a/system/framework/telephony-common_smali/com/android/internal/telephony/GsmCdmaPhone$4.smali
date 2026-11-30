.class Lcom/android/internal/telephony/GsmCdmaPhone$4;
.super Landroid/content/BroadcastReceiver;
.source "GsmCdmaPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/GsmCdmaPhone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/GsmCdmaPhone;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 469
    iput-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 472
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mBroadcastReceiver: action "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GsmCdmaPhone"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 474
    const-string v0, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    const-string v2, "android.telephony.extra.SLOT_INDEX"

    if-eqz v0, :cond_40

    .line 476
    iget-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget p1, p1, Lcom/android/internal/telephony/Phone;->mPhoneId:I

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ne p1, p2, :cond_10a

    .line 477
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/16 p1, 0x2b

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_10a

    .line 479
    :cond_40
    const-string v0, "android.telecom.action.CURRENT_TTY_MODE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_56

    .line 480
    const-string p1, "android.telecom.extra.CURRENT_TTY_MODE"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 482
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->-$$Nest$mupdateTtyMode(Lcom/android/internal/telephony/GsmCdmaPhone;I)V

    goto/16 :goto_10a

    .line 483
    :cond_56
    const-string v0, "android.telecom.action.TTY_PREFERRED_MODE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    .line 484
    const-string p1, "android.telecom.extra.TTY_PREFERRED_MODE"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 486
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->-$$Nest$mupdateUiTtyMode(Lcom/android/internal/telephony/GsmCdmaPhone;I)V

    goto/16 :goto_10a

    .line 487
    :cond_6b
    const-string v0, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 488
    iget-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget p1, p1, Lcom/android/internal/telephony/Phone;->mPhoneId:I

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ne p1, v0, :cond_10a

    .line 491
    iget-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    const-string v0, "android.telephony.extra.SIM_STATE"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lcom/android/internal/telephony/GsmCdmaPhone;->-$$Nest$fputmSimState(Lcom/android/internal/telephony/GsmCdmaPhone;I)V

    .line 493
    iget-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-static {p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->-$$Nest$fgetmSimState(Lcom/android/internal/telephony/GsmCdmaPhone;)I

    move-result p1

    const/16 p2, 0xa

    if-ne p1, p2, :cond_10a

    iget-object p1, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 494
    invoke-static {p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->-$$Nest$mcurrentSlotSubIdChanged(Lcom/android/internal/telephony/GsmCdmaPhone;)Z

    move-result p1

    if-eqz p1, :cond_10a

    .line 495
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/Phone;->setNetworkSelectionModeAutomatic(Landroid/os/Message;)V

    goto :goto_10a

    .line 500
    :cond_a1
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_SIMLOCK_ADB_SUPPORT:Z

    if-eqz v0, :cond_10a

    .line 501
    const-string v0, "android.telephony.action.MOTO_ENABLE_SIMLOCK"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "string"

    if-eqz v0, :cond_d9

    .line 502
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 503
    iget-object p2, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Enable SIM lock "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 504
    iget-object p2, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/16 v0, 0x56

    invoke-virtual {p2, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    .line 505
    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 506
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_10a

    .line 507
    :cond_d9
    const-string v0, "android.telephony.action.MOTO_DISABLE_SIMLOCK"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10a

    .line 508
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 509
    iget-object p2, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Disable SIM lock "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->logd(Ljava/lang/String;)V

    .line 510
    iget-object p2, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/16 v0, 0x57

    invoke-virtual {p2, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    .line 511
    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 512
    iget-object p0, p0, Lcom/android/internal/telephony/GsmCdmaPhone$4;->this$0:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_10a
    :goto_10a
    return-void
.end method
