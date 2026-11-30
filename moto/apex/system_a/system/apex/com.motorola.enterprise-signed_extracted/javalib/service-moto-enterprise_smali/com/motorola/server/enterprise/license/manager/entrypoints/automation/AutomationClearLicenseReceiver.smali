.class public Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AutomationClearLicenseReceiver.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;)V
    .registers 3

    .line 29
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->mContext:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    .line 32
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->wireBroadcastReceiver()V

    return-void
.end method

.method private isSecureHardware()Z
    .registers 1

    .line 50
    invoke-static {}, Lcom/motorola/server/enterprise/license/manager/gateways/adapters/LicenseDeviceAndBuildInfo;->isSecureHardware()Z

    move-result p0

    return p0
.end method

.method private wireBroadcastReceiver()V
    .registers 4

    .line 36
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->isSecureHardware()Z

    move-result v0

    if-nez v0, :cond_13

    .line 37
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.motorola.enterprise.tests.automation.ACTION_CLEAR_LICENSE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 38
    iget-object v1, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_13
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->isSecureHardware()Z

    move-result p1

    if-nez p1, :cond_b

    .line 45
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/automation/AutomationClearLicenseReceiver;->mEnroller:Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/license/manager/domain/interactors/LicenseEnroller;->clearLicense()V

    :cond_b
    return-void
.end method
