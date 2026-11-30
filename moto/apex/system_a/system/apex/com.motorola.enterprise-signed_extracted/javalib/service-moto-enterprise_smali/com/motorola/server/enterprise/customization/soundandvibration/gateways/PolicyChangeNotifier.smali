.class public Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;
.super Ljava/lang/Object;
.source "PolicyChangeNotifier.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    return-void
.end method

.method private createIntent(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)Landroid/content/Intent;
    .registers 4

    .line 39
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 40
    const-string v0, "com.motorola.enterprise.SOUND_AND_VIBRATION_RESTRICTION_CHANGE"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 42
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    const-string v1, "PolicyStatus"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 43
    const-string v0, "AllowUserEditSound"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 44
    const-string v0, "AllowUserEditVibration"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditVibration()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/high16 p1, 0x1000000

    .line 45
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object p0
.end method


# virtual methods
.method public notifyChange(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;->createIntent(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)Landroid/content/Intent;

    move-result-object p1

    .line 32
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 33
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object p1

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    .line 34
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilegeAsUser(Landroid/content/Context;Landroid/os/UserHandle;)V

    return-void
.end method
