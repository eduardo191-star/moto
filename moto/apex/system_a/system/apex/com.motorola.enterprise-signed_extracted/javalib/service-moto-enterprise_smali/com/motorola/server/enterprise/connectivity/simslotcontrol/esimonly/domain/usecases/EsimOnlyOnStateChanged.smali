.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;
.super Ljava/lang/Object;
.source "EsimOnlyOnStateChanged.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private getPolicyStatus()Z
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 5

    .line 25
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->getPolicyStatus()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 28
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 29
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 30
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isEsimSlot(I)Z

    move-result v2

    if-nez v2, :cond_10

    .line 31
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/EsimOnlyOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    goto :goto_10

    :cond_32
    return-void
.end method
