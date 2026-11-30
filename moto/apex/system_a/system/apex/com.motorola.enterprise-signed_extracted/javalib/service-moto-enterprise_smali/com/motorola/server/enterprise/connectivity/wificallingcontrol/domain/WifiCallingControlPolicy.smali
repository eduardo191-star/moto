.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "WifiCallingControlPolicy.java"

# interfaces
.implements Lcom/motorola/server/enterprise/common/domain/interfaces/IntentBlockable;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WifiCallingControlPolicy"


# instance fields
.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

.field private final mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

.field private final mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 58
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 60
    new-instance p2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;

    invoke-direct {p2, p4}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/MotoDevicePolicyDataControlImpl;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    .line 62
    iput-object p5, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 63
    new-instance p3, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;

    invoke-direct {p3, p1, p5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    .line 64
    new-instance p4, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WifiCallingControlTilesImpl;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    .line 65
    new-instance p4, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;

    invoke-direct {p4, p1, p2, p3, p5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/entrypoints/WiFiCallingControlChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    .line 68
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->registerListener()V

    return-void
.end method

.method private isSameAsOldPolicies(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z
    .registers 5

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    if-eqz p1, :cond_33

    .line 106
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result v1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result v2

    if-ne v1, v2, :cond_33

    .line 107
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result v1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result v2

    if-ne v1, v2, :cond_33

    .line 108
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result v0

    if-ne p1, v0, :cond_33

    .line 109
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Values for \'WiFi Calling Control\' wasn\'t changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_33
    const/4 p0, 0x0

    return p0
.end method

.method private isWiFiCallingRestricted()Z
    .registers 2

    .line 156
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    .line 157
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 158
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result p0

    if-nez p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private registerListener()V
    .registers 2

    .line 72
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    :cond_b
    return-void
.end method


# virtual methods
.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 169
    const-string p0, "wcc"

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 95
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 137
    invoke-static {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 39
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 189
    const-string p0, "Is user allowed to edit,Wi-Fi Calling State"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 3

    .line 179
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 180
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 183
    :cond_29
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

    .line 85
    const-string p0, "wifi_calling_control"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 174
    const-string p0, "Connectivity"

    return-object p0
.end method

.method public hasRestrictionForIntent(Landroid/content/Intent;)Z
    .registers 2

    .line 193
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->hasUserRestriction()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 194
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;-><init>()V

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/RestrictedIntentsMapper;->isIntentRestricted(Landroid/content/Intent;)Z

    move-result p0

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public hasUserRestriction()Z
    .registers 1

    .line 152
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->isWiFiCallingRestricted()Z

    move-result p0

    return p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V
    .registers 11

    .line 117
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invokeApis: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getWifiCallingState()Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isUserAllowedToEdit()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 117
    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;

    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    iget-object v6, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    iget-object v7, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    iget-object v8, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 122
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/SetWiFiCallingControl;->execute(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->invokeApis(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 79
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->isFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 8

    .line 163
    new-instance v6, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mPolicyFieldsStorage:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControl:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mWifiCallingControlTiles:Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;

    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;

    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;-><init>(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/PolicyFieldsStorage;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControlTiles;Lcom/motorola/server/enterprise/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 164
    invoke-virtual {v6}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/usecases/ResetWifiCallingControl;->execute()V

    return-void
.end method

.method protected serialize(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 127
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->serialize(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    .line 142
    invoke-static {}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->setSerializedDefaultValues()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z
    .registers 2

    .line 100
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->isSameAsOldPolicies(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 39
    check-cast p1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;->validatePolicyConfig(Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;)Z

    move-result p0

    return p0
.end method
