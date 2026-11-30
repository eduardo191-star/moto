.class public Lcom/motorola/server/enterprise/connectivity/WifiPolicy;
.super Ljava/lang/Object;
.source "WifiPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WifiPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method public static synthetic $r8$lambda$GzhVYU916tEk8jKdEaaHFOlS4Xc(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->lambda$getWifiSsids$0(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mContext:Landroid/content/Context;

    .line 41
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private applyMinimumRequiredWifiSecurityLevelPolicy(I)V
    .registers 2

    .line 182
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V

    return-void
.end method

.method private applyWifiSsidPolicy(ILjava/util/Set;)V
    .registers 4

    .line 163
    new-instance v0, Landroid/app/admin/WifiSsidPolicy;

    invoke-direct {v0, p1, p2}, Landroid/app/admin/WifiSsidPolicy;-><init>(ILjava/util/Set;)V

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyWifiSsidPolicy(Landroid/app/admin/WifiSsidPolicy;)V

    return-void
.end method

.method private applyWifiSsidPolicy(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 2

    .line 167
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V

    return-void
.end method

.method private disconnectBlockedWifiNetwork(Ljava/lang/String;)V
    .registers 10

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnectBlockedWifiNetwork: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_28

    .line 111
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Could not get WifiManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 115
    :cond_28
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 117
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    .line 118
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformSSIDStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 120
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_38
    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 121
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "currConfig: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 123
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    .line 124
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "removeNetwork: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 126
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    goto :goto_38

    .line 129
    :cond_92
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private disconnectNotAllowedWifiNetwork(Ljava/lang/String;)V
    .registers 10

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnectNotAllowedWifiNetwork: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_28

    .line 85
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Could not get WifiManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 89
    :cond_28
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 91
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    .line 92
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformSSIDStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 94
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_38
    :goto_38
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 95
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "currConfig: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_38

    .line 98
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "removeNetwork: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 100
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    goto :goto_38

    .line 103
    :cond_92
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private getWifiSsids(Ljava/lang/String;)Ljava/util/Set;
    .registers 2

    .line 171
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformSSIDStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 173
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 174
    const-string p1, ""

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/motorola/server/enterprise/connectivity/WifiPolicy$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy$$ExternalSyntheticLambda0;-><init>()V

    .line 177
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 178
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static synthetic lambda$getWifiSsids$0(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;
    .registers 2

    .line 177
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-static {p0}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    return-object p0
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 186
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 187
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public checkConnectedWifiNetwork(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 133
    iget v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    if-eqz v0, :cond_2a

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    goto :goto_2e

    .line 140
    :cond_b
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    .line 141
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->getWifiSsids(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 140
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyWifiSsidPolicy(ILjava/util/Set;)V

    .line 142
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->disconnectBlockedWifiNetwork(Ljava/lang/String;)V

    goto :goto_2e

    .line 135
    :cond_1a
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    .line 136
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->getWifiSsids(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    .line 135
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyWifiSsidPolicy(ILjava/util/Set;)V

    .line 137
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->disconnectNotAllowedWifiNetwork(Ljava/lang/String;)V

    goto :goto_2e

    :cond_2a
    const/4 p1, 0x0

    .line 145
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyWifiSsidPolicy(Landroid/app/admin/WifiSsidPolicy;)V

    :goto_2e
    return-void
.end method

.method public disconnectUnsecureWifiNetwork(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 11

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disconnectUnsecureWifiNetwork: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 47
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_2a

    .line 49
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Could not get WifiManager"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 53
    :cond_2a
    iget-boolean p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    const/4 v1, 0x0

    if-nez p1, :cond_33

    .line 55
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyMinimumRequiredWifiSecurityLevelPolicy(I)V

    return-void

    .line 59
    :cond_33
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 61
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object p1

    .line 62
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3f
    :goto_3f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_ad

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    .line 63
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "currConfig: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v8, v4, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 66
    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v6, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v6

    if-eqz v6, :cond_3f

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    .line 67
    invoke-virtual {v6, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v5

    if-nez v5, :cond_3f

    .line 69
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "removeNetwork: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->logd(Ljava/lang/String;)V

    .line 71
    iget v4, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    goto :goto_3f

    .line 74
    :cond_ad
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 77
    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->applyMinimumRequiredWifiSecurityLevelPolicy(I)V

    return-void
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 151
    const-string v0, ""

    iput-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    const/4 v0, 0x0

    .line 152
    iput v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    .line 153
    iput-boolean v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    .line 155
    :try_start_9
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetWifiSsidPolicyByMotoDpms()V

    .line 156
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    goto :goto_1c

    :catch_14
    move-exception p0

    .line 158
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Could not reset wifi policy in DPMS"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1c
    return-void
.end method
