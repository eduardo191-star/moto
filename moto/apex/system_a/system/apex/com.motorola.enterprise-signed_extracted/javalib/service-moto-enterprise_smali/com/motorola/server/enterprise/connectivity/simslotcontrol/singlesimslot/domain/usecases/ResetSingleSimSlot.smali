.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;
.super Ljava/lang/Object;
.source "ResetSingleSimSlot.java"


# instance fields
.field private final mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

.field private final mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V
    .registers 5

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 32
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 33
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 34
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-void
.end method

.method private powerUpAllSimSlots()V
    .registers 4

    .line 62
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 64
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 65
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_a

    :cond_20
    return-void
.end method

.method private savePolicyState()V
    .registers 3

    .line 57
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setSlotPolicyEnabled(Z)V

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setUndefinedNotBlockedSlot()V
    .registers 2

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->setNotBlockedSlotId(I)V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    if-nez v0, :cond_7

    return-void

    .line 41
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isMultiSim()Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 43
    :cond_10
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->setUndefinedNotBlockedSlot()V

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->savePolicyState()V

    .line 47
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->powerUpAllSimSlots()V

    .line 49
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/ResetSingleSimSlot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    return-void
.end method
