.class public Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;
.super Ljava/lang/Object;
.source "OnRebootMobileDataControl.java"


# instance fields
.field private final mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V
    .registers 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 24
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-void
.end method

.method private isPolicyEnforced(I)Z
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


# virtual methods
.method public execute()V
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->mMotoDevicePolicyDataDao:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mMobileDataState:I

    .line 30
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->isPolicyEnforced(I)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 31
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/usecases/OnRebootMobileDataControl;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    :cond_13
    return-void
.end method
