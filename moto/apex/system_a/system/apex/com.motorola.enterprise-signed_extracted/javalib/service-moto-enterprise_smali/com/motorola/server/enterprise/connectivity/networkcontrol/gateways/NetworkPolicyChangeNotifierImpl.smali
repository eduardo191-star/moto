.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;
.super Ljava/lang/Object;
.source "NetworkPolicyChangeNotifierImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private sendStateChangeBroadcasts(Ljava/lang/String;)V
    .registers 4

    .line 35
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 36
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x1000000

    .line 37
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 38
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;->mContext:Landroid/content/Context;

    const-string v1, "com.motorola.enterprise.permission.MOTO_DEVICE_POLICY_CHANGED"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object p1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;->mContext:Landroid/content/Context;

    invoke-interface {p1, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public notifyMobileDataChange()V
    .registers 2

    .line 31
    const-string v0, "com.motorola.enterprise.MOBILE_DATA_RESTRICTION_CHANGE"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;->sendStateChangeBroadcasts(Ljava/lang/String;)V

    return-void
.end method

.method public notifyWifiChange()V
    .registers 2

    .line 26
    const-string v0, "com.motorola.enterprise.WIFI_RESTRICTION_CHANGE"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;->sendStateChangeBroadcasts(Ljava/lang/String;)V

    return-void
.end method
