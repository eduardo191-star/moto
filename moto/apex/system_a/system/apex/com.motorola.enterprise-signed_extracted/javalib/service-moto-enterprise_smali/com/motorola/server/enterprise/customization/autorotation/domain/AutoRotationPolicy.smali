.class public Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;
.super Ljava/lang/Object;
.source "AutoRotationPolicy.java"


# static fields
.field private static final DEBUG_LOG:Z

.field private static final TAG:Ljava/lang/String; = "AutoRotationPolicy"


# instance fields
.field private final mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    .line 39
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 40
    new-instance v1, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;

    invoke-direct {v1, p1, p2, v0}, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    .line 43
    new-instance p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;

    invoke-direct {p0, p2, v0, v1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;)V

    .line 44
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnRebootAutoRotateControl;->execute()V

    return-void
.end method

.method private isNewValuesSameAsOld(I)Z
    .registers 2

    .line 80
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    if-ne p1, p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private isValidRotationMode(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :cond_b
    :goto_b
    return p0
.end method


# virtual methods
.method public getAutoRotationPolicyType()I
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    return p0
.end method

.method public isAutoRotationPolicyEnforced()Z
    .registers 3

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 67
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v1, 0x2

    if-ne p0, v1, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :cond_10
    :goto_10
    return v0
.end method

.method public reset()V
    .registers 2

    .line 76
    new-instance v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;-><init>(Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/ResetAutoRotate;->execute()V

    return-void
.end method

.method public setPolicy(I)V
    .registers 5

    .line 48
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AutoRotationPolicy.setPolicy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->isNewValuesSameAsOld(I)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 51
    sget-boolean p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->DEBUG_LOG:Z

    if-eqz p0, :cond_25

    .line 52
    const-string p0, "Value for Auto Rotation Control not changed"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    return-void

    .line 57
    :cond_26
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->isValidRotationMode(I)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 61
    new-instance v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;-><init>(Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;)V

    .line 62
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->execute(I)V

    return-void

    .line 58
    :cond_3b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Auto Rotation Policy value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
