.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;
.super Ljava/lang/Object;
.source "SetSingleSimSlot.java"


# instance fields
.field private final mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

.field private final mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V
    .registers 5

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 33
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 34
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 35
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-void
.end method

.method private applySingleSimSlot()V
    .registers 6

    .line 60
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 63
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 64
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getIccId(I)Ljava/lang/String;

    move-result-object v3

    .line 66
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_b

    :cond_28
    if-eqz v1, :cond_2f

    .line 69
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->setSlotAsSingleSim(Ljava/lang/Integer;)V

    const/4 v1, 0x0

    goto :goto_b

    .line 73
    :cond_2f
    iget-object v3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v3, v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    goto :goto_b

    :cond_39
    return-void
.end method

.method private powerUpAllSimSlots()V
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 81
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 82
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_a

    :cond_20
    return-void
.end method

.method private savePolicyState(Z)V
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setSlotPolicyEnabled(Z)V

    .line 56
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setSlotAsSingleSim(Ljava/lang/Integer;)V
    .registers 2

    .line 87
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->setNotBlockedSlotId(I)V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 3

    .line 39
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isMultiSim()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-eqz p1, :cond_14

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->applySingleSimSlot()V

    .line 45
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    goto :goto_1c

    .line 47
    :cond_14
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->powerUpAllSimSlots()V

    .line 48
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 51
    :goto_1c
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->savePolicyState(Z)V

    return-void
.end method
