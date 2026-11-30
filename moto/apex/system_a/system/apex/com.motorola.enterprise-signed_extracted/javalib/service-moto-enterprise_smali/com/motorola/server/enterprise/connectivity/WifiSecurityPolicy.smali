.class public Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;
.super Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;
.source "WifiSecurityPolicy.java"


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mWifiSecurityObserver:Landroid/database/ContentObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 37
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 39
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mWifiSecurityObserver:Landroid/database/ContentObserver;

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 50
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->observePolicy()V

    :cond_1a
    return-void
.end method

.method private enforce(I)V
    .registers 4

    .line 78
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->savePolicy(I)V

    .line 79
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->removeObserver()V

    .line 81
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->observePolicy()V

    .line 82
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->updateProvider(I)V

    .line 83
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private savePolicy(I)V
    .registers 3

    .line 114
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    .line 115
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method isOldAndNewValuesSame(I)Z
    .registers 2

    .line 135
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    if-ne p0, p1, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method public isPolicyEnabled()Z
    .registers 2

    .line 74
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionWifiState:I

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method observePolicy()V
    .registers 4

    .line 88
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 92
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 93
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getWifiSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mWifiSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method removeObserver()V
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mWifiSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method resetData()V
    .registers 2

    .line 108
    const-string v0, "WifiSecurityPolicy: cleanData"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 109
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->savePolicy(I)V

    .line 110
    const-string v0, "com.motorola.enterprise.NETWORK_PROTECTION_WIFI_SECURITY_CHANGE"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method public setPolicy(I)V
    .registers 4

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiSecurityPolicy: setPolicy - policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->isOldAndNewValuesSame(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 122
    const-string p1, "WifiSecurityPolicy: setPolicy: new values are same as old one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 126
    :cond_20
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 127
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->enforce(I)V

    .line 128
    const-string p1, "com.motorola.enterprise.NETWORK_PROTECTION_WIFI_SECURITY_CHANGE"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    goto :goto_32

    .line 130
    :cond_2f
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->release()V

    :goto_32
    return-void
.end method

.method updateProvider(I)V
    .registers 4

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiSecurityPolicy: updateProvider: policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 62
    :cond_1b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 64
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 65
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getWifiSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object v1

    .line 67
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->convertPolicyStateToSettingValue(I)I

    move-result p1

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v1, p1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingIntForUser(Ljava/lang/String;II)V

    return-void
.end method
