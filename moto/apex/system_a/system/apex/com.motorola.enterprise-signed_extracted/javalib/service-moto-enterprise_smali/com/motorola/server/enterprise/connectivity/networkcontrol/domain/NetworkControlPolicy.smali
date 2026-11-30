.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;
.super Ljava/lang/Object;
.source "NetworkControlPolicy.java"


# instance fields
.field private final mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 37
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkControlImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 38
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/gateways/NetworkPolicyChangeNotifierImpl;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    .line 39
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;

    invoke-direct {v1, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/entrypoints/MobileDataSimStateChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 42
    new-instance p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;

    invoke-direct {p0, p2, v1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->execute()V

    return-void
.end method

.method private isMobileDataStateSameAsOldValue(I)Z
    .registers 2

    .line 80
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private isPolicyStateValid(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-lt p1, p0, :cond_7

    const/4 v0, 0x3

    if-gt p1, v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method

.method private isWifiStateSameAsOldValue(I)Z
    .registers 2

    .line 84
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method


# virtual methods
.method public isMobileDataAlwaysOffEnabled()Z
    .registers 2

    .line 102
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method public isMobileDataAlwaysOnEnabled()Z
    .registers 2

    .line 98
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public isMobileDataRestrictionEnabled()Z
    .registers 3

    .line 93
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_18

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 94
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :cond_18
    :goto_18
    return v1
.end method

.method public isWifiAlwaysOffEnabled()Z
    .registers 2

    .line 115
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method public isWifiAlwaysOnEnabled()Z
    .registers 2

    .line 111
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public isWifiRestrictionEnabled()Z
    .registers 3

    .line 106
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_18

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 107
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :cond_18
    :goto_18
    return v1
.end method

.method public resetPolicies()V
    .registers 3

    .line 76
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/ResetNetworkControl;->execute()V

    return-void
.end method

.method public setMobileDataState(I)V
    .registers 6

    .line 46
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isMobileDataStateSameAsOldValue(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 47
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Mobile Data - New value is equal to old one."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 51
    :cond_e
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isPolicyStateValid(I)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 52
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Mobile Data - Invalid value for policy."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 56
    :cond_1c
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V

    .line 57
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->execute(I)V

    return-void
.end method

.method public setWifiState(I)V
    .registers 5

    .line 61
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isWifiStateSameAsOldValue(I)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 62
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Wi-Fi - New value is equal to old one."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 66
    :cond_e
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isPolicyStateValid(I)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 67
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Wi-Fi - Invalid value for policy."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 71
    :cond_1c
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 72
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->execute(I)V

    return-void
.end method
