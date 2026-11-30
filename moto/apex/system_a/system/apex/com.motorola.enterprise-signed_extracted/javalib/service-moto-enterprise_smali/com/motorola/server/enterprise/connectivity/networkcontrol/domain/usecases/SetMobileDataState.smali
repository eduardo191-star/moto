.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;
.super Ljava/lang/Object;
.source "SetMobileDataState.java"


# instance fields
.field private final mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public static synthetic $r8$lambda$rHi1JGKC6DTvLyCxm8W4GkjIkOc(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->lambda$execute$0(I)V

    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    .line 35
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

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

    .line 84
    :goto_8
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-interface {v3}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->isWifiEnabled()Z

    move-result v3

    if-eqz v3, :cond_1d

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 85
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    if-ne p0, v2, :cond_1b

    goto :goto_1d

    :cond_1b
    move p0, v0

    goto :goto_1e

    :cond_1d
    :goto_1d
    move p0, v1

    :goto_1e
    if-eqz p1, :cond_23

    if-eqz p0, :cond_23

    move v0, v1

    :cond_23
    return v0
.end method

.method private isPolicyStateRestrictive(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :cond_8
    :goto_8
    return p0
.end method

.method private synthetic lambda$execute$0(I)V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mNetworkControl:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->convertStateToBoolean(I)Z

    move-result p0

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkControl;->setMobileDataState(Z)V

    return-void
.end method

.method private savePolicyState(I)V
    .registers 3

    .line 99
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 100
    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 101
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method enforceLock(Ljava/lang/Object;)V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    .line 79
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->savePolicyState(I)V

    return-void
.end method

.method public execute(I)V
    .registers 5

    .line 39
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->isDeviceBecomingUnreachable(I)Z

    move-result v0

    if-nez v0, :cond_39

    .line 46
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->isPolicyStateRestrictive(I)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 47
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;)V

    new-instance v2, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;)V

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithReturn;Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithParam;)V

    .line 51
    :try_start_1b
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;I)V

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier;->apply(Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/utils/ReleaseLockApplier$RunnableWithException;)V

    .line 55
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->savePolicyState(I)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_26} :catch_27

    goto :goto_33

    :catch_27
    move-exception p0

    .line 57
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Network Control:Mobile Data - Error enabling policy."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 61
    :cond_30
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->releaseLock()Ljava/lang/Object;

    .line 64
    :goto_33
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mChangeNotifier:Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/interfaces/NetworkPolicyChangeNotifier;->notifyMobileDataChange()V

    return-void

    .line 40
    :cond_39
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Network Control:Mobile Data - Wifi and Mobile Data can\'t be off at the same time, otherwise, it will be unreachable!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method releaseLock()Ljava/lang/Object;
    .registers 3

    .line 68
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 69
    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    const/4 v1, 0x3

    .line 71
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->savePolicyState(I)V

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/SetMobileDataState;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 74
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
