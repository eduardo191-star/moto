.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;
.super Ljava/lang/Object;
.source "ResetDisableSimCards.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

.field private final mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 28
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 29
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private isPolicyEnabled()Z
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    return p0
.end method

.method private resetPolicyState()V
    .registers 3

    .line 52
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 4

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->isPolicyEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 38
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 40
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 41
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_11

    .line 43
    :cond_27
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->resetPolicyState()V

    .line 44
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/ResetDisableSimCards;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    return-void
.end method
