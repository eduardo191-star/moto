.class public Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "DisallowRecentAppsPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DisallowRecentAppsPolicy"


# instance fields
.field private final mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 41
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 43
    new-instance p2, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/gateways/RecentAppsImpl;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    .line 45
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result p0

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;

    invoke-direct {p1, p2}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;-><init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/OnDeviceBoot;->execute(Z)V

    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 51
    const-string p0, "dra"

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 31
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;
    .registers 2

    .line 107
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 31
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;
    .registers 2

    .line 112
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 137
    const-string p0, "State: "

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 1

    .line 132
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->isFeatureEnabled()Z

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
    const/4 p0, 0x2

    return p0
.end method

.method protected getPolicyCode()Ljava/lang/String;
    .registers 1

    .line 102
    const-string p0, "disallow_recent_apps"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 56
    const-string p0, "System"

    return-object p0
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 31
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->invokeApis(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)V

    return-void
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)V
    .registers 6

    .line 79
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invokeApis: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result p1

    .line 82
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;-><init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/SetDisallowRecentApps;->execute(Z)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 61
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    .line 62
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 2

    .line 127
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->mRecentApps:Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;-><init>(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/interfaces/RecentApps;)V

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/usecases/ResetDisallowRecentApps;->execute()V

    return-void
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 31
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->serialize(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected serialize(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 87
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    .line 122
    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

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

    .line 31
    check-cast p1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)Z

    move-result p0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;)Z
    .registers 3

    .line 67
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;

    if-eqz p1, :cond_1f

    .line 69
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicyConfig;->getIsFeatureEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_1f

    .line 70
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Value for \'Disallow Recent Apps\' not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method
