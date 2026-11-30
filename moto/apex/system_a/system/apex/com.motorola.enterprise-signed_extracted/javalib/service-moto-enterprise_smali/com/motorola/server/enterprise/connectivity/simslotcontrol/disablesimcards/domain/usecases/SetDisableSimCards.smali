.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;
.super Ljava/lang/Object;
.source "SetDisableSimCards.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

.field private final mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 31
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 32
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 33
    invoke-virtual {p3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private currentPolicyStatus()Z
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    return p0
.end method

.method private isWifiAlwaysOffEnabled()Z
    .registers 2

    .line 67
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    return p0
.end method

.method private powerDownSlots()V
    .registers 4

    .line 71
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->getSlotsIds()Ljava/util/List;

    move-result-object v0

    .line 73
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 74
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->disableSlot(I)V

    goto :goto_a

    :cond_20
    return-void
.end method

.method private powerUpSlots()V
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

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
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->enableSlot(I)V

    goto :goto_a

    :cond_20
    return-void
.end method

.method private savePolicyState(Ljava/lang/Boolean;)V
    .registers 3

    .line 87
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    .line 88
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mUserdata:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 3

    .line 37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->currentPolicyStatus()Z

    move-result v0

    if-ne p1, v0, :cond_12

    .line 38
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_11

    .line 39
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "disableSimCards new value is equals to current one."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    return-void

    :cond_12
    if-eqz p1, :cond_2a

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->isWifiAlwaysOffEnabled()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_2a

    .line 45
    :cond_1b
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Error in disableSimCards: SIM cards cannot be disabled because wifiState is set to ALWAYS_OFF."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "SIM cards cannot be disabled because wifiState is set to ALWAYS_OFF."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2a
    :goto_2a
    if-eqz p1, :cond_35

    .line 52
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->powerDownSlots()V

    .line 53
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    goto :goto_3d

    .line 55
    :cond_35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->powerUpSlots()V

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 59
    :goto_3d
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->savePolicyState(Ljava/lang/Boolean;)V

    return-void
.end method
