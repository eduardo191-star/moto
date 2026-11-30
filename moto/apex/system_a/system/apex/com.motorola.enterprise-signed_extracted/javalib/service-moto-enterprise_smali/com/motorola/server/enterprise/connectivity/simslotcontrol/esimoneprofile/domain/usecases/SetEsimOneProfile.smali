.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;
.super Ljava/lang/Object;
.source "SetEsimOneProfile.java"


# instance fields
.field private final mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    .line 26
    iput-object p3, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    return-void
.end method

.method private savePolicyState(Z)V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 41
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(Z)V
    .registers 3

    if-eqz p1, :cond_d

    .line 31
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mEsimOneProfile:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;->deleteEsimProfilesExceptPrimaryOne()V

    .line 32
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->registerListener()V

    goto :goto_12

    .line 34
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    .line 36
    :goto_12
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/SetEsimOneProfile;->savePolicyState(Z)V

    return-void
.end method
