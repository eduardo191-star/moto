.class public abstract Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.super Ljava/lang/Object;
.source "BasePolicy.java"

# interfaces
.implements Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;
.implements Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;
.implements Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;
.implements Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;
.implements Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "BasePolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mContext:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 55
    iput-object p3, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 56
    iput-object p4, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 57
    iput-object p5, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private checkLicense(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 85
    iget-object p1, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    return-void
.end method

.method private checkManagedMode(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 81
    iget-object p1, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getMinimumManagedMode()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    return-void
.end method

.method private notifyManagedUser()V
    .registers 4

    .line 111
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isDeviceInPO()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 112
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 114
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mContext:Landroid/content/Context;

    .line 115
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object p0

    .line 114
    invoke-interface {v1, v2, v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilegeAsUser(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;)V

    :cond_1d
    return-void
.end method


# virtual methods
.method public getAnalyticsValue()Ljava/lang/String;
    .registers 1

    .line 169
    invoke-interface {p0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->isFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "1"

    goto :goto_b

    :cond_9
    const-string p0, "0"

    :goto_b
    return-object p0
.end method

.method public abstract getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
.end method

.method protected abstract getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
.end method

.method public getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 144
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getFields()Landroid/os/Bundle;

    move-result-object v0

    .line 145
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x3

    sparse-switch v2, :sswitch_data_98

    goto :goto_3f

    :sswitch_17
    const-string v2, "String[]"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    move v1, v5

    goto :goto_40

    :sswitch_21
    const-string v2, "Boolean"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    move v1, v4

    goto :goto_40

    :sswitch_2b
    const-string v2, "Integer"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    const/4 v1, 0x0

    goto :goto_40

    :sswitch_35
    const-string v2, "String"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    move v1, v3

    goto :goto_40

    :cond_3f
    :goto_3f
    const/4 v1, -0x1

    :goto_40
    if-eqz v1, :cond_89

    if-eq v1, v4, :cond_7a

    if-eq v1, v3, :cond_73

    if-eq v1, v5, :cond_6e

    .line 155
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object p1, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPolicyField: incompatible type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", returning default value"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 155
    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 153
    :cond_6e
    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 151
    :cond_73
    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_7a
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 147
    :cond_89
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :sswitch_data_98
    .sparse-switch
        -0x6bc5b3cf -> :sswitch_35
        -0x2811e6e2 -> :sswitch_2b
        0x67140408 -> :sswitch_21
        0x6ed80f53 -> :sswitch_17
    .end sparse-switch
.end method

.method protected abstract getFields()Landroid/os/Bundle;
.end method

.method public getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;
    .registers 1

    .line 131
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-object p0
.end method

.method protected abstract getMinimumManagedMode()I
.end method

.method protected abstract getPolicyCode()Ljava/lang/String;
.end method

.method protected getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 126
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getSerializedPolicyState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public hasUserRestriction()Z
    .registers 1

    .line 185
    invoke-interface {p0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->isFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method protected abstract invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
.end method

.method protected notifyChange(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 4

    .line 105
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object p1

    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mContext:Landroid/content/Context;

    .line 106
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-interface {p1, v0, v1}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;Ljava/lang/String;)V

    .line 107
    invoke-direct {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->notifyManagedUser()V

    return-void
.end method

.method protected persistPoliciesState()V
    .registers 1

    .line 99
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->persistPoliciesState()V

    return-void
.end method

.method public resetPolicyStateInMemory()V
    .registers 2

    .line 174
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->setSerializedDefaultValues()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->setPolicyStateInMemory(Ljava/lang/String;)V

    return-void
.end method

.method protected abstract serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
.end method

.method public set(Landroid/os/Bundle;)V
    .registers 4

    .line 63
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p1

    .line 65
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->checkManagedMode(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V

    .line 66
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->checkLicense(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 68
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V

    .line 69
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->persistPoliciesState()V

    .line 71
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->shouldNotifyChange()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 72
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->notifyChange(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    :try_end_2a
    .catch Ljava/security/InvalidParameterException; {:try_start_0 .. :try_end_2a} :catch_2b

    goto :goto_35

    :catch_2b
    move-exception p0

    .line 76
    sget-object p1, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/security/InvalidParameterException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_35
    :goto_35
    return-void
.end method

.method protected setPolicyStateInMemory(Ljava/lang/String;)V
    .registers 3

    .line 180
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 93
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->setPolicyStateInMemory(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected abstract setSerializedDefaultValues()Ljava/lang/String;
.end method

.method protected abstract shouldNotifyChange()Z
.end method

.method protected abstract validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
.end method
