.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;
.super Ljava/lang/Object;
.source "SingleSimSlotPolicy.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 6

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mContext:Landroid/content/Context;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 31
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;-><init>()V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    .line 32
    new-instance v2, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;

    invoke-direct {v2, v0, p1, p2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/entrypoints/SingleSimStateChangedListenerImpl;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V

    iput-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->registerListener()V

    return-void
.end method

.method private registerListener()V
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    return-void
.end method


# virtual methods
.method public getMemoryStore()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-object p0
.end method

.method public getSimChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-object p0
.end method

.method public getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    return-object p0
.end method

.method public isUnderSingleSimSlotPolicy()Z
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    return p0
.end method

.method public isUnderSingleSimSlotPolicyForSlot(I)Z
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 61
    :cond_c
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->getNotBlockedSlotId()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_16

    return v1

    :cond_16
    if-eq p0, p1, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method
