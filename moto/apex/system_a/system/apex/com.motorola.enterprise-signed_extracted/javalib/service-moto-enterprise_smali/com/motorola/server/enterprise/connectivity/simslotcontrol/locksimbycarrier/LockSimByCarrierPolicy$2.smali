.class Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$2;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "LockSimByCarrierPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)V
    .registers 2

    .line 263
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 1

    .line 266
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->-$$Nest$mapplyRestrictionsRules(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;)V

    return-void
.end method
