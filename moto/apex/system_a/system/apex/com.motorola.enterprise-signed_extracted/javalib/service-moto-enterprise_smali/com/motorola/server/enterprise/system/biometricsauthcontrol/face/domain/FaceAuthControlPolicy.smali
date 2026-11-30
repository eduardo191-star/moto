.class public Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "FaceAuthControlPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FaceAuthControlPolicy"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 33
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 94
    const-string p0, "bface"

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 26
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;
    .registers 2

    .line 74
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 26
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;
    .registers 2

    .line 79
    invoke-static {p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 120
    const-string p0, "State"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 1

    .line 115
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->isFeatureEnabled()Z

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

    .line 69
    const-string p0, "biometric_face_auth_control"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 99
    const-string p0, "System"

    return-object p0
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 26
    check-cast p1, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->invokeApis(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)V

    return-void
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)V
    .registers 5

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invokeApis: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->getIsFeatureEnabled()Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    .line 105
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->getIsFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 2

    const/4 v0, 0x0

    .line 110
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->notifyChange(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V

    return-void
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 26
    check-cast p1, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->serialize(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected serialize(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 54
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    .line 89
    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 26
    check-cast p1, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)Z

    move-result p0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;)Z
    .registers 3

    .line 38
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;

    if-eqz p1, :cond_1f

    .line 40
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->getIsFeatureEnabled()Z

    move-result p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicyConfig;->getIsFeatureEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_1f

    .line 41
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Value for \'Face Auth Control Policy\' not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method
