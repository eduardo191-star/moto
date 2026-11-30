.class public Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;
.super Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;
.source "HotspotSecurityPolicy.java"


# instance fields
.field private final mHotspotSecurityObserver:Landroid/database/ContentObserver;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 36
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 38
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mHotspotSecurityObserver:Landroid/database/ContentObserver;

    .line 48
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->observePolicy()V

    :cond_1a
    return-void
.end method

.method private enforce(I)V
    .registers 4

    .line 77
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->savePolicy(I)V

    .line 78
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 79
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->removeObserver()V

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->observePolicy()V

    .line 81
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->updateProvider(I)V

    .line 82
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 138
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private savePolicy(I)V
    .registers 3

    .line 113
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    .line 114
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method isOldAndNewValuesSame(I)Z
    .registers 2

    .line 134
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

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

    .line 73
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionHotspotState:I

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method observePolicy()V
    .registers 4

    .line 87
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 91
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 92
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getHotspotSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 94
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSecureSettingUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 96
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mHotspotSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method removeObserver()V
    .registers 2

    .line 102
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mHotspotSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method resetData()V
    .registers 2

    .line 107
    const-string v0, "HotspotSecurityPolicy: cleanData"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 108
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->savePolicy(I)V

    .line 109
    const-string v0, "com.motorola.enterprise.NETWORK_PROTECTION_HOTSPOT_SECURITY_CHANGE"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method public setPolicy(I)V
    .registers 4

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HotspotSecurityPolicy: setPolicy - policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->isOldAndNewValuesSame(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 121
    const-string p1, "HotspotSecurityPolicy: setPolicy: new values are same as old one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 125
    :cond_20
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 126
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->enforce(I)V

    .line 127
    const-string p1, "com.motorola.enterprise.NETWORK_PROTECTION_HOTSPOT_SECURITY_CHANGE"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    goto :goto_32

    .line 129
    :cond_2f
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->release()V

    :goto_32
    return-void
.end method

.method updateProvider(I)V
    .registers 4

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HotspotSecurityPolicy: updateProvider: policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 57
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_1b

    return-void

    .line 61
    :cond_1b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 63
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 64
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getHotspotSecuritySecurePropertyName()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->convertPolicyStateToSettingValue(I)I

    move-result p1

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v1, p1, v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putSecureSettingIntForUser(Ljava/lang/String;II)V

    return-void
.end method
