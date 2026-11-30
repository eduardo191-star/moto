.class Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;
.super Landroid/content/BroadcastReceiver;
.source "DataSubSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/datasub/DataSubSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/datasub/DataSubSelector;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 65
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 66
    .local v0, "action":Ljava/lang/String;
    if-nez v0, :cond_7

    .line 67
    return-void

    .line 69
    :cond_7
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive: action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V

    .line 70
    const-string v1, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 71
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleSimStateChanged(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V

    goto/16 :goto_fb

    .line 72
    :cond_2e
    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 73
    const-string v1, "subscription"

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 75
    .local v1, "nDefaultDataSubId":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nDefaultDataSubId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V

    .line 76
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v2, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleDefaultDataChanged(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V

    .line 77
    .end local v1    # "nDefaultDataSubId":I
    goto/16 :goto_fb

    :cond_5c
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b6

    .line 78
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    const-string v2, "state"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fputmAirplaneModeOn(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V

    .line 79
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_AIRPLANE_MODE_CHANGED, enabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fgetmAirplaneModeOn(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fgetmAirplaneModeOn(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z

    move-result v1

    if-nez v1, :cond_fb

    .line 81
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fgetmIsNeedWaitAirplaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z

    move-result v1

    if-eqz v1, :cond_a8

    .line 82
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fputmIsNeedWaitAirplaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V

    .line 83
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleAirPlaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V

    .line 85
    :cond_a8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fgetmIsNeedWaitAirplaneModeOffRoaming(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z

    move-result v1

    if-eqz v1, :cond_fb

    .line 86
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1, v3}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$fputmIsNeedWaitAirplaneModeOffRoaming(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V

    goto :goto_fb

    .line 91
    :cond_b6
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c4

    .line 92
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleSubinfoRecordUpdated(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V

    goto :goto_fb

    .line 93
    :cond_c4
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_df

    .line 94
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSubsidyLockForOmSupported()Z

    move-result v1

    if-eqz v1, :cond_df

    .line 95
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    const-string v2, "DataSubSelector receive CONNECTIVITY_ACTION"

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleConnectivityAction(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V

    goto :goto_fb

    .line 97
    :cond_df
    invoke-static {}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$sfgetACTION_BOOT_COMPLETE()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fb

    .line 98
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->isSubsidyLockForOmSupported()Z

    move-result v1

    if-eqz v1, :cond_fb

    .line 99
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    const-string v2, "DataSubSelector receive ACTION_BOOT_COMPLETE"

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;->this$0:Lcom/mediatek/internal/telephony/datasub/DataSubSelector;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->-$$Nest$mhandleBootCompleteAction(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V

    .line 102
    :cond_fb
    :goto_fb
    return-void
.end method
