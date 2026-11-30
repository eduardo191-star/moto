.class public Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "DisallowSettingsActionsBarPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DisallowSettingsActionsBarPolicy"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 34
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 98
    const-string p0, "dsabp"

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 24
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;
    .registers 2

    .line 78
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 24
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;
    .registers 2

    .line 83
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 113
    const-string p0, "State"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 1

    .line 108
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->isFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "true"

    goto :goto_b

    :cond_9
    const-string p0, "false"

    :goto_b
    return-object p0
.end method

.method protected getFields()Landroid/os/Bundle;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getMinimumManagedMode()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method protected getPolicyCode()Ljava/lang/String;
    .registers 1

    .line 73
    const-string p0, "disallow_settings_actions_bar"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 103
    const-string p0, "System"

    return-object p0
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 24
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->invokeApis(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)V

    return-void
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)V
    .registers 2

    .line 0
    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 118
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->state()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 1

    .line 0
    return-void
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 24
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->serialize(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected serialize(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 57
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->state()Z

    move-result p0

    .line 56
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    .line 93
    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 24
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)Z

    move-result p0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;)Z
    .registers 3

    .line 39
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    if-eqz p1, :cond_1f

    .line 41
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->state()Z

    move-result p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->state()Z

    move-result v0

    if-ne p1, v0, :cond_1f

    .line 42
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Value for \'Disallow Settings Actions Bar\' not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method
