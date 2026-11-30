.class public Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "DataRoamingByAppPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DataRoamingByAppPolicy"


# instance fields
.field private final mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

.field private final mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 13

    .line 54
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 56
    new-instance v3, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;

    invoke-direct {v3, p1, p5}, Lcom/motorola/server/enterprise/connectivity/dataroaming/gateways/DataRoamingByAppImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    .line 57
    new-instance v4, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;

    invoke-direct {v4, p1, p4, v3, p5}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/DataRoamingChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 59
    new-instance v6, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;

    invoke-direct {v6, p1, p4, v3, p5}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/EnhancedDataRoamingChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object v6, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    .line 61
    new-instance p2, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;

    move-object v0, p2

    move-object v1, p1

    move-object v2, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/motorola/server/enterprise/connectivity/dataroaming/entrypoints/SimStateChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    .line 65
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;

    invoke-direct {p0, p4, p2, p5}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/OnDeviceBoot;->execute()V

    return-void
.end method

.method private static listEqualsIgnoreOrder(Ljava/util/List;Ljava/util/List;)Z
    .registers 3

    .line 114
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 70
    const-string p0, "drapp"

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;
    .registers 2

    .line 150
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;
    .registers 3

    if-eqz p1, :cond_17

    .line 156
    const-string p0, ";"

    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 157
    array-length p1, p0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_17

    const/4 p1, 0x0

    .line 158
    aget-object p1, p0, p1

    const/4 v0, 0x1

    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->fromSerializedConfig(Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    move-result-object p0

    return-object p0

    .line 161
    :cond_17
    const-string p0, "false"

    const-string p1, ""

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->fromSerializedConfig(Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 91
    const-string p0, "App List"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 2

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 81
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    .line 82
    const-string v0, ", "

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getAppList()Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 85
    :cond_17
    const-string p0, "None"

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

    .line 145
    const-string p0, "data_roaming_by_app"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 75
    const-string p0, "Connectivity"

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)V
    .registers 7

    .line 119
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getIsFeatureEnabled()Z

    move-result v0

    .line 120
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getAppList()Ljava/util/List;

    move-result-object p1

    .line 122
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invokeApis: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-direct {v1, v2, v3, v4, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V

    .line 125
    invoke-virtual {v1, v0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/SetDataRoamingByApp;->execute(ZLjava/util/List;)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->invokeApis(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 96
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    .line 97
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getIsFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 5

    .line 176
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingByApp:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mDataRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->mEnhancedRoamingChangedListener:Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;-><init>(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingByApp;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/interfaces/DataRoamingChangedListener;)V

    .line 177
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/usecases/ResetDataRoamingByApp;->execute()V

    return-void
.end method

.method public resetPolicyStateInMemory()V
    .registers 2

    .line 181
    const-string v0, "false;"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->setPolicyStateInMemory(Ljava/lang/String;)V

    return-void
.end method

.method protected serialize(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 130
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->serialize(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    .line 171
    const-string p0, "false;"

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)Z
    .registers 5

    .line 102
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    if-eqz p1, :cond_2d

    .line 104
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getIsFeatureEnabled()Z

    move-result v1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getIsFeatureEnabled()Z

    move-result v2

    if-ne v1, v2, :cond_2d

    .line 105
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getAppList()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;->getAppList()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->listEqualsIgnoreOrder(Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 106
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Value for \'Data Roaming by App\' not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_2d
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicyConfig;)Z

    move-result p0

    return p0
.end method
