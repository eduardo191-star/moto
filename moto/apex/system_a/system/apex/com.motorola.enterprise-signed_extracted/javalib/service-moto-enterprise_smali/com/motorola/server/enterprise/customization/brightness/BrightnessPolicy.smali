.class public Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;
.super Ljava/lang/Object;
.source "BrightnessPolicy.java"


# instance fields
.field private final mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 27
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    new-instance v1, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, p2, v1}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    .line 33
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->registerAndUnregisterAsNeeded()V

    return-void
.end method

.method private getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->from(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    return-object p0
.end method

.method private registerAndUnregisterAsNeeded()V
    .registers 3

    .line 37
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;-><init>(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)V

    return-void
.end method


# virtual methods
.method public getBrightnessLevel()I
    .registers 1

    .line 60
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result p0

    return p0
.end method

.method public getBrightnessObserver()Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    return-object p0
.end method

.method public getBrightnessPriority()I
    .registers 1

    .line 56
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result p0

    return p0
.end method

.method public isBrightnessUserRestricted()Z
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_17

    const/4 p0, 0x1

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    return p0
.end method
