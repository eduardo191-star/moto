.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;
.super Ljava/lang/Object;
.source "SetWifiState.java"


# instance fields
.field private final mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;


# direct methods
.method public static synthetic $r8$lambda$YIzr6mp2BsxtXx_FMr4r5q6EUvE(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->lambda$execute$0(I)V

    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    return-void
.end method

.method private convertStateToBoolean(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_4

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method private isDeviceBecomingUnreachable(I)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne p1, v2, :cond_7

    move p1, v1

    goto :goto_8

    :cond_7
    move p1, v0

    .line 87
    :goto_8
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-interface {v3}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->isMobileDataEnabled()Z

    move-result v3

    if-eqz v3, :cond_27

    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 88
    invoke-virtual {v3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v3

    iget v3, v3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    if-eq v3, v2, :cond_27

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 89
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    move p0, v0

    goto :goto_28

    :cond_27
    :goto_27
    move p0, v1

    :goto_28
    if-eqz p1, :cond_2d

    if-eqz p0, :cond_2d

    move v0, v1

    :cond_2d
    return v0
.end method

.method private synthetic lambda$execute$0(I)V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 58
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->convertStateToBoolean(I)Z

    move-result p0

    .line 57
    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->setWifiState(Z)V

    return-void
.end method

.method private savePolicyState(I)V
    .registers 3

    .line 99
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 100
    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    .line 101
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method enforceLock(Ljava/lang/Object;)V
    .registers 2

    .line 82
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->disableWifiChange()V

    return-void
.end method

.method public execute(I)V
    .registers 6

    .line 36
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->isDeviceBecomingUnreachable(I)Z

    move-result v0

    if-nez v0, :cond_58

    const/4 v0, 0x1

    .line 43
    const-string v1, "Network Control:Wi-Fi - Error enabling policy."

    if-eq p1, v0, :cond_3c

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1d

    const/4 v0, 0x3

    if-ne p1, v0, :cond_15

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->releaseLock()Ljava/lang/Void;

    goto :goto_48

    .line 68
    :cond_15
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Network Control:Wi-Fi - Invalid state value"

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 55
    :cond_1d
    :try_start_1d
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;

    new-instance v2, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;)V

    new-instance v3, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;)V

    invoke-direct {v0, v2, v3}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;)V

    .line 57
    new-instance v2, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;I)V

    invoke-virtual {v0, v2}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->apply(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_34} :catch_35

    goto :goto_48

    :catch_35
    move-exception p0

    .line 60
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 46
    :cond_3c
    :try_start_3c
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->releaseLock()Ljava/lang/Void;

    .line 47
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->convertStateToBoolean(I)Z

    move-result v2

    invoke-interface {v0, v2}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->setWifiState(Z)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_48} :catch_51

    .line 71
    :goto_48
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->savePolicyState(I)V

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;->notifyWifiChange()V

    return-void

    :catch_51
    move-exception p0

    .line 49
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 37
    :cond_58
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Wi-Fi - Wifi and Mobile Data can\'t be off at the same time, otherwise, device will be unreachable!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Network Control:Wi-Fi - Wifi and Mobile Datacan\'t be off at the same time, otherwise, device will be unreachable!"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method releaseLock()Ljava/lang/Void;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetWifiState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->enableWifiChange()V

    const/4 p0, 0x0

    return-object p0
.end method
