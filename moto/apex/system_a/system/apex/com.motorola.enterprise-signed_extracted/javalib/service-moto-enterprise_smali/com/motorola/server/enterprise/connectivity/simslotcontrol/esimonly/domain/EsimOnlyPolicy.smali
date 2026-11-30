.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;
.super Ljava/lang/Object;
.source "EsimOnlyPolicy.java"


# static fields
.field private static final DEBUG_LOG:Z

.field private static final TAG:Ljava/lang/String; = "EsimOnlyPolicy"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    .line 31
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;

    invoke-direct {v1, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/entrypoints/EsimOnlyStateChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 34
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->registerListener()V

    return-void
.end method

.method private isNewValuesSameAsOld(Z)Z
    .registers 2

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 66
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private registerListener()V
    .registers 2

    .line 70
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    if-eqz v0, :cond_f

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    :cond_f
    return-void
.end method


# virtual methods
.method public isEsimOnlyEnforced()Z
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOnlyState:Z

    return p0
.end method

.method public isEsimOnlyRestrictionEnabledForSlot(I)Z
    .registers 3

    .line 56
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->isEsimOnlyEnforced()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isEsimSlot(I)Z

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public reset()V
    .registers 4

    .line 60
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 61
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/ResetEsimOnly;->execute()V

    return-void
.end method

.method public setPolicy(Z)V
    .registers 5

    .line 38
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Applying eSim Only policy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->isNewValuesSameAsOld(Z)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 41
    sget-boolean p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->DEBUG_LOG:Z

    if-eqz p0, :cond_25

    .line 42
    const-string p0, "User is trying to apply same configuration as before."

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    return-void

    .line 47
    :cond_26
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V

    .line 48
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/usecases/SetEsimOnly;->execute(Z)V

    return-void
.end method
