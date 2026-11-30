.class Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;
.super Landroid/content/BroadcastReceiver;
.source "MtkSuppServHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkSuppServHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 736
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 739
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 740
    .local v0, "action":Ljava/lang/String;
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 741
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mhandleSubinfoUpdate(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)V

    goto/16 :goto_af

    .line 742
    :cond_13
    const-string v1, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_DONE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto/16 :goto_af

    .line 744
    :cond_1d
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_45

    .line 745
    const-string v1, "state"

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 746
    .local v1, "bAirplaneModeOn":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_AIRPLANE_MODE_CHANGED, bAirplaneModeOn = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 748
    .end local v1    # "bAirplaneModeOn":Z
    goto :goto_af

    :cond_45
    const-string v1, "android.intent.action.ACTION_SUPPLEMENTARY_SERVICE_UT_TEST"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    .line 750
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    const-string v2, "ACTION_SUPPLEMENTARY_SERVICE_UT_TEST"

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 751
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$misSupportSuppServUTTest(Lcom/mediatek/internal/telephony/MtkSuppServHelper;)Z

    move-result v1

    if-nez v1, :cond_5d

    .line 752
    return-void

    .line 754
    :cond_5d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mmakeMtkSuppServUtTest(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Landroid/content/Intent;)Lcom/mediatek/internal/telephony/MtkSuppServUtTest;

    move-result-object v1

    .line 755
    .local v1, "ssUtTest":Lcom/mediatek/internal/telephony/MtkSuppServUtTest;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->run()V

    .line 756
    .end local v1    # "ssUtTest":Lcom/mediatek/internal/telephony/MtkSuppServUtTest;
    goto :goto_af

    :cond_67
    const-string v1, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a0

    .line 757
    const-string v1, "android.telephony.extra.SIM_STATE"

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 759
    .local v1, "simStatus":I
    const-string v2, "subscription"

    const/4 v3, -0x1

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 761
    .local v2, "subId":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ACTION_SIM_APPLICATION_STATE_CHANGED: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", subId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 763
    nop

    .line 764
    return-void

    .line 766
    .end local v1    # "simStatus":I
    .end local v2    # "subId":I
    :cond_a0
    const-string v1, "com.mediatek.systemupdate.UPDATE_SUCCESSFUL"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_af

    .line 767
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSuppServHelper$2;->this$0:Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    const-string v2, "ACTION_SYSTEM_UPDATE_SUCCESSFUL"

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->-$$Nest$mlogd(Lcom/mediatek/internal/telephony/MtkSuppServHelper;Ljava/lang/String;)V

    .line 769
    :cond_af
    :goto_af
    return-void
.end method
