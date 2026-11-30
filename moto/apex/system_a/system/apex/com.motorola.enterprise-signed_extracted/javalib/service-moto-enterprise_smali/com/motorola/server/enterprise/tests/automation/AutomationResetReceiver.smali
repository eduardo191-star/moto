.class public Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AutomationResetReceiver.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 3

    .line 29
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->mContext:Landroid/content/Context;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    .line 32
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->wireBroadcastReceiver()V

    return-void
.end method

.method private isSecureHardware()Z
    .registers 1

    .line 50
    invoke-static {}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->isSecureHardware()Z

    move-result p0

    return p0
.end method

.method private wireBroadcastReceiver()V
    .registers 4

    .line 36
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->isSecureHardware()Z

    move-result v0

    if-nez v0, :cond_13

    .line 37
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.motorola.enterprise.tests.automation.ACTION_RESET_POLICIES"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 38
    iget-object v1, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_13
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->isSecureHardware()Z

    move-result p1

    if-nez p1, :cond_b

    .line 45
    iget-object p0, p0, Lcom/motorola/server/enterprise/tests/automation/AutomationResetReceiver;->mMotoDpms:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->resetPolicies()V

    :cond_b
    return-void
.end method
