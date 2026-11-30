.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;
.super Ljava/lang/Object;
.source "SingleSimSlotOnStateChanged.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mContext:Landroid/content/Context;

    .line 34
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 35
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 36
    iput-object p4, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    return-void
.end method

.method private disableSlot(I)V
    .registers 2

    .line 95
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    return-void
.end method

.method private powerUpAllSimSlots()V
    .registers 4

    .line 87
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 89
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 90
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_a

    :cond_20
    return-void
.end method

.method private setUndefinedNotBlockedSlot()V
    .registers 2

    .line 83
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->setNotBlockedSlotId(I)V

    return-void
.end method


# virtual methods
.method public execute(ILjava/lang/String;)V
    .registers 8

    .line 40
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSlotPolicyEnabled:Z

    .line 41
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->getNotBlockedSlotId()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, p1, :cond_10

    move v1, v3

    goto :goto_11

    :cond_10
    move v1, v2

    .line 42
    :goto_11
    const-string v4, "ABSENT"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v0, :cond_23

    if-eqz v1, :cond_23

    if-eqz v4, :cond_23

    .line 48
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->setUndefinedNotBlockedSlot()V

    .line 49
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->powerUpAllSimSlots()V

    .line 52
    :cond_23
    const-string v1, "READY"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 53
    const-string v4, "LOCKED"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez v1, :cond_36

    if-eqz p2, :cond_34

    goto :goto_36

    :cond_34
    move p2, v2

    goto :goto_37

    :cond_36
    :goto_36
    move p2, v3

    :goto_37
    if-eqz v0, :cond_6b

    if-eqz p2, :cond_6b

    .line 59
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->getNotBlockedSlotId()I

    move-result p2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_46

    move p2, v3

    goto :goto_47

    :cond_46
    move p2, v2

    .line 61
    :goto_47
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->getNotBlockedSlotId()I

    move-result v0

    if-eq v0, p1, :cond_50

    move v2, v3

    :cond_50
    if-eqz p2, :cond_58

    .line 64
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->setNotBlockedSlotId(I)V

    goto :goto_6b

    :cond_58
    if-eqz v2, :cond_6b

    .line 66
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->getNotBlockedSlotId()I

    move-result p2

    if-ge p1, p2, :cond_68

    .line 74
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->mMemoryStore:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;->setNotBlockedSlotId(I)V

    move p1, p2

    .line 77
    :cond_68
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SingleSimSlotOnStateChanged;->disableSlot(I)V

    :cond_6b
    :goto_6b
    return-void
.end method
