.class Lcom/mediatek/internal/telephony/RadioManager$1;
.super Landroid/content/BroadcastReceiver;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/RadioManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/RadioManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/RadioManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/RadioManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BroadcastReceiver: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 391
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->onReceiveSimStateChangedIntent(Landroid/content/Intent;)V

    goto/16 :goto_b1

    .line 392
    :cond_2d
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.mediatek.internal.telephony.RadioManager.intent.action.FORCE_SET_RADIO_POWER"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 393
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$monReceiveForceSetRadioPowerIntent(Lcom/mediatek/internal/telephony/RadioManager;Landroid/content/Intent;)V

    goto/16 :goto_b1

    .line 394
    :cond_40
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.ACTION_WIFI_ONLY_MODE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 395
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->onReceiveWifiOnlyModeStateChangedIntent(Landroid/content/Intent;)V

    goto :goto_b1

    .line 396
    :cond_52
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mediatek.intent.action.WFC_POWER_ON_MODEM"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 397
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->onReceiveWifiStateChangedIntent(Landroid/content/Intent;)V

    goto :goto_b1

    .line 398
    :cond_64
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_DONE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c

    .line 399
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_FAILED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b1

    .line 401
    :cond_7c
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 402
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    iget-boolean v1, v1, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    iget v2, v2, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    const/16 v3, 0x80

    invoke-static {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 405
    :cond_95
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fgetmIsDsbpChanging(Lcom/mediatek/internal/telephony/RadioManager;)[Z

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_ac

    .line 406
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$fputmIsPendingRadioByDsbpChanging(Lcom/mediatek/internal/telephony/RadioManager;Z)V

    goto :goto_b1

    .line 408
    :cond_ac
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager$1;->this$0:Lcom/mediatek/internal/telephony/RadioManager;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->-$$Nest$msetRadioPowerAfterCapabilitySwitch(Lcom/mediatek/internal/telephony/RadioManager;)V

    .line 411
    :cond_b1
    :goto_b1
    return-void
.end method
