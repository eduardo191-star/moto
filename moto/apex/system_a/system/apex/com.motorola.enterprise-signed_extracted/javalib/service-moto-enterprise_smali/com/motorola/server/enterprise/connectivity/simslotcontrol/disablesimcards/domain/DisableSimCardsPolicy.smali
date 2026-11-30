.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;
.super Ljava/lang/Object;
.source "DisableSimCardsPolicy.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mContext:Landroid/content/Context;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 31
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;

    invoke-direct {v1, v0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/entrypoints/DisableSimCardsChangedListenerImpl;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->registerListener()V

    return-void
.end method

.method private registerListener()V
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    return-void
.end method


# virtual methods
.method public getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    return-object p0
.end method

.method public getSimStateChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-object p0
.end method

.method public isSimCardsRestrictionEnabled()Z
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableSimCards:Z

    return p0
.end method
