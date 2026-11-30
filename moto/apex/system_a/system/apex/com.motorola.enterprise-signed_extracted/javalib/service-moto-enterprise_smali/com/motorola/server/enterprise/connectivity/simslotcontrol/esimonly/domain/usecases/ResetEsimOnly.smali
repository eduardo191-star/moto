.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;
.super Ljava/lang/Object;
.source "ResetEsimOnly.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 24
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 25
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private isPolicyEnabled()Z
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 5

    .line 29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->isPolicyEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 33
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 35
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 36
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 37
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isEsimSlot(I)Z

    move-result v2

    if-nez v2, :cond_16

    .line 38
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_16

    :cond_38
    return-void
.end method
