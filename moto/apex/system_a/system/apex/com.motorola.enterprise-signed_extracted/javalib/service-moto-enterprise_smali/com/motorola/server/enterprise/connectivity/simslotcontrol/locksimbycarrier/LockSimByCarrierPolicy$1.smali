.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "LockSimByCarrierPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)V
    .registers 2

    .line 240
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 244
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 245
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, -0xdb21ee7

    if-eq v0, v1, :cond_11

    goto :goto_50

    :cond_11
    const-string v0, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    .line 247
    const-string p1, "ss"

    .line 248
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 249
    const-string p2, "LOADED"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2d

    .line 250
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$mapplyRestrictionsRules(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)V

    goto :goto_57

    .line 251
    :cond_2d
    const-string p2, "ABSENT"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    .line 252
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$mgetData(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedSlots:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 253
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$mgetData(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_57

    .line 257
    :cond_50
    :goto_50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    const-string p1, "Unrecognized action. No action has been taken."

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$mslogd(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;Ljava/lang/String;)V

    :cond_57
    :goto_57
    return-void
.end method
