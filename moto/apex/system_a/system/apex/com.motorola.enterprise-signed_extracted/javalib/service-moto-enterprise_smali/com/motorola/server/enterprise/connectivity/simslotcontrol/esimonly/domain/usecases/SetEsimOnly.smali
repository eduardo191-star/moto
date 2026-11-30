.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;
.super Ljava/lang/Object;
.source "SetEsimOnly.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 26
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-void
.end method

.method private powerDownPhysicalSimSlots()V
    .registers 5

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 42
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 43
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isEsimSlot(I)Z

    move-result v2

    if-nez v2, :cond_a

    .line 44
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    goto :goto_a

    :cond_2c
    return-void
.end method

.method private powerUpPhysicalSimSlots()V
    .registers 5

    .line 50
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 51
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 52
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isEsimSlot(I)Z

    move-result v2

    if-nez v2, :cond_a

    .line 53
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_a

    :cond_2c
    return-void
.end method

.method private savePolicyState(Z)V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 60
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    .line 61
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 3

    if-eqz p1, :cond_b

    .line 31
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->powerDownPhysicalSimSlots()V

    .line 32
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    goto :goto_13

    .line 34
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->powerUpPhysicalSimSlots()V

    .line 37
    :goto_13
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->savePolicyState(Z)V

    return-void
.end method
