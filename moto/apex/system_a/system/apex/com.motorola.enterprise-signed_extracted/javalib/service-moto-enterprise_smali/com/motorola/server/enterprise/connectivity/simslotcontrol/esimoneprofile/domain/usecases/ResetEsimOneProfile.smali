.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;
.super Ljava/lang/Object;
.source "ResetEsimOneProfile.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private isPolicyEnabled()Z
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEsimOneProfileState:Z

    return p0
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 25
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->isPolicyEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 29
    :cond_7
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/usecases/ResetEsimOneProfile;->mSimStateChangedListener:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;->unregisterListener()V

    return-void
.end method
