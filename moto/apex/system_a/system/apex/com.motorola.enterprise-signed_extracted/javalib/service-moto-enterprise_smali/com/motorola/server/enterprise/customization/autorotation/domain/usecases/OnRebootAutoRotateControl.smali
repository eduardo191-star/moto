.class public Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;
.super Ljava/lang/Object;
.source "OnRebootAutoRotateControl.java"


# instance fields
.field private final mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    .line 34
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private isAutoRotationPolicyEnforced()Z
    .registers 3

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    .line 46
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_13

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :cond_14
    :goto_14
    return v1
.end method


# virtual methods
.method public execute()V
    .registers 2

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->isAutoRotationPolicyEnforced()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 41
    :cond_7
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;->registerListener()V

    return-void
.end method
