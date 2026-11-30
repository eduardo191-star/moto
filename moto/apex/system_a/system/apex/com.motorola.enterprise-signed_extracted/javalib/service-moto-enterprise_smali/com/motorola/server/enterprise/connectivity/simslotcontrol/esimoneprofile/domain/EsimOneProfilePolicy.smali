.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;
.super Ljava/lang/Object;
.source "EsimOneProfilePolicy.java"


# instance fields
.field private final mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;-><init>(Landroid/content/Context;)V

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 34
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;

    invoke-direct {v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    .line 35
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;

    invoke-direct {v0, p1, p2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/entrypoints/EsimOneProfileStateChangedListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->registerListener()V

    return-void
.end method

.method private isNewValuesSameAsOld(Z)Z
    .registers 2

    .line 62
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 63
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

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

    .line 67
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    if-eqz v0, :cond_f

    .line 69
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    :cond_f
    return-void
.end method


# virtual methods
.method public isEsimOneProfileEnforced()Z
    .registers 1

    .line 54
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    return p0
.end method

.method public reset()V
    .registers 3

    .line 58
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->execute()V

    return-void
.end method

.method public setPolicy(Z)V
    .registers 5

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Applying eSim One profile policy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logi(Ljava/lang/String;)V

    .line 44
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->isNewValuesSameAsOld(Z)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 45
    const-string p0, "User is trying to apply same configuration as before."

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logd(Ljava/lang/String;)V

    return-void

    .line 49
    :cond_20
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;

    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V

    .line 50
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->execute(Z)V

    return-void
.end method
