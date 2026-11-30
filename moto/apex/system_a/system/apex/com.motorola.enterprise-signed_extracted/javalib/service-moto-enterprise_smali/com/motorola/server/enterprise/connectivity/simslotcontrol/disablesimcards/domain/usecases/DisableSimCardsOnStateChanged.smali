.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;
.super Ljava/lang/Object;
.source "DisableSimCardsOnStateChanged.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 28
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mContext:Landroid/content/Context;

    .line 29
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private getPolicyStatus()Z
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 4

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->getPolicyStatus()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 37
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 39
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 40
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/DisableSimCardsOnStateChanged;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    goto :goto_10

    :cond_26
    return-void
.end method
