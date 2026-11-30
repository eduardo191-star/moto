.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;
.super Ljava/lang/Object;
.source "OnChangeEsimOneProfileState.java"


# instance fields
.field private final mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    return-void
.end method

.method private getPolicyStatus()Z
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->getPolicyStatus()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 28
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/OnChangeEsimOneProfileState;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;->deleteEsimProfilesExceptPrimaryOne()V

    :cond_b
    return-void
.end method
