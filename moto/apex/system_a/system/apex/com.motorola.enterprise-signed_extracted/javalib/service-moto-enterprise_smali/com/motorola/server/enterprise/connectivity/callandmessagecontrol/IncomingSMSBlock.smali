.class public Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "IncomingSMSBlock.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mMotoAccess:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    const-class v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingCallBlock;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 41
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 43
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->mMotoAccess:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;

    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 142
    const-string p0, "ismsb"

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;
    .registers 2

    .line 115
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 28
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;
    .registers 2

    .line 85
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 28
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 162
    const-string p0, "Pettern List"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 3

    .line 152
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    .line 153
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 154
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->serialize(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :cond_15
    const-string p0, "None"

    return-object p0
.end method

.method public getFields()Landroid/os/Bundle;
    .registers 5

    .line 120
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    .line 121
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 123
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 122
    const-string v3, "IncomingSMSBlockListType"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToExcept()Ljava/util/List;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    .line 124
    const-string v1, "IncomingSMSBlockExceptionListType"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    return-object v0
.end method

.method protected getMinimumManagedMode()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected getPolicyCode()Ljava/lang/String;
    .registers 1

    .line 53
    const-string p0, "incoming_sms_block_list"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 147
    const-string p0, "Connectivity"

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)V
    .registers 5

    .line 90
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->mMotoAccess:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;

    .line 93
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    const/4 v0, 0x3

    .line 92
    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->putMotoStateForPolicy(ZI)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 28
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->invokeApis(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 109
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    .line 110
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 3

    .line 131
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->mMotoAccess:Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->putMotoStateForPolicy(ZI)V

    return-void
.end method

.method protected serialize(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)Ljava/lang/String;
    .registers 2

    .line 99
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 28
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->serialize(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    .line 137
    const-string p0, ""

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_f

    .line 59
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Incoming config is null"

    invoke-interface {p0, p1, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 63
    :cond_f
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    .line 65
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object v2

    .line 66
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToExcept()Ljava/util/List;

    move-result-object p1

    .line 67
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToBlock()Ljava/util/List;

    move-result-object v3

    .line 68
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;->getNumbersToExcept()Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x0

    .line 70
    invoke-interface {v2, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 71
    invoke-interface {p1, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 72
    invoke-interface {v3, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 73
    invoke-interface {v1, v4}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 75
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 76
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Values to block or to except not changed."

    invoke-interface {p0, p1, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_4a
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 28
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;->validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/policyconfig/CallAndMessageControlConfig;)Z

    move-result p0

    return p0
.end method
