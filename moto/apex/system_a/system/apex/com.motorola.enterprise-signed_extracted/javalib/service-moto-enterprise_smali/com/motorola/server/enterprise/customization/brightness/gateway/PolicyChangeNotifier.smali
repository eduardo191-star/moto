.class public Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;
.super Ljava/lang/Object;
.source "PolicyChangeNotifier.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    return-void
.end method

.method private createIntent(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)Landroid/content/Intent;
    .registers 4

    .line 35
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 36
    const-string v0, "com.motorola.enterprise.BRIGHTNESS_RESTRICTION_CHANGE"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 38
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result v0

    const-string v1, "PolicyStatus"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 39
    const-string v0, "BrightnessLevel"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 40
    const-string v0, "BrightnessPriority"

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 p1, 0x1000000

    .line 41
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    return-object p0
.end method


# virtual methods
.method public notifyChange(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)V
    .registers 5

    .line 25
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;->createIntent(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)Landroid/content/Intent;

    move-result-object p1

    .line 27
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 28
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    invoke-virtual {v2, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 29
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 30
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object p1

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;->mContext:Landroid/content/Context;

    invoke-interface {p1, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method
