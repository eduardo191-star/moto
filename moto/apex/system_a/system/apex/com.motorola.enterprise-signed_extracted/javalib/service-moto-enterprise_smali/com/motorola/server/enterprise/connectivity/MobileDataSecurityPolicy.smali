.class public Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;
.super Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;
.source "MobileDataSecurityPolicy.java"


# static fields
.field static final enable2gProviderUri:Landroid/net/Uri;


# instance fields
.field final mContext:Landroid/content/Context;

.field private final mMobileDataSecurityObserver:Landroid/database/ContentObserver;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 33
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    .line 34
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "com.motorola.settings.network.telephony"

    .line 35
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->enable2gProviderUri:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 44
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mContext:Landroid/content/Context;

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mMobileDataSecurityObserver:Landroid/database/ContentObserver;

    .line 56
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_16

    .line 57
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->observePolicy()V

    :cond_16
    return-void
.end method

.method private enforce(I)V
    .registers 4

    .line 83
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->savePolicy(I)V

    .line 84
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 85
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->removeObserver()V

    .line 86
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->observePolicy()V

    .line 87
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->updateProvider(I)V

    .line 88
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private savePolicy(I)V
    .registers 3

    .line 110
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    .line 111
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method isOldAndNewValuesSame(I)Z
    .registers 2

    .line 131
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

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

    .line 79
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNetworkProtectionMobileDataState:I

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result p0

    return p0
.end method

.method observePolicy()V
    .registers 4

    .line 93
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->enable2gProviderUri:Landroid/net/Uri;

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mMobileDataSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method removeObserver()V
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mMobileDataSecurityObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method resetData()V
    .registers 2

    .line 104
    const-string v0, "MobileDataSecurityPolicy: cleanData"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 105
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->savePolicy(I)V

    .line 106
    const-string v0, "com.motorola.enterprise.NETWORK_PROTECTION_MOBILE_DATA_SECURITY_CHANGE"

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    return-void
.end method

.method public setPolicy(I)V
    .registers 4

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MobileDataSecurityPolicy: setPolicy - policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->isOldAndNewValuesSame(I)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 118
    const-string p1, "MobileDataSecurityPolicy: setPolicy: new values are same as old one."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 122
    :cond_20
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->isPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 123
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->enforce(I)V

    .line 124
    const-string p1, "com.motorola.enterprise.NETWORK_PROTECTION_MOBILE_DATA_SECURITY_CHANGE"

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->sendPolicyBroadcast(Ljava/lang/String;)V

    goto :goto_32

    .line 126
    :cond_2f
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->release()V

    :goto_32
    return-void
.end method

.method updateProvider(I)V
    .registers 6

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MobileDataSecurityPolicy: updateProvider: policyState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    const/4 v0, 0x3

    if-ne p1, v0, :cond_18

    return-void

    .line 67
    :cond_18
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x2

    if-ne p1, v1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    .line 68
    :goto_23
    const-string v1, "set2gchecked_extra"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 70
    :try_start_28
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->enable2gProviderUri:Landroid/net/Uri;

    const-string v2, "set2gchecked"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_36} :catch_37

    goto :goto_50

    :catch_37
    move-exception p1

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MobileDataSecurityPolicy: Error setting provider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    :goto_50
    return-void
.end method
