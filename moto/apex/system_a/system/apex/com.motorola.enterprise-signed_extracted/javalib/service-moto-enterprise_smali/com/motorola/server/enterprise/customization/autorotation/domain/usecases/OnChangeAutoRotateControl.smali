.class public Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;
.super Ljava/lang/Object;
.source "OnChangeAutoRotateControl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "OnChangeAutoRotateControl"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 3

    .line 33
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    .line 37
    :try_start_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->enableAutoRotate()V

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->resetUserRotationFlag()V

    goto :goto_35

    :catch_16
    move-exception p0

    goto :goto_2e

    :cond_18
    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 40
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->disableAutoRotate()V

    .line 41
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->resetUserRotationFlag()V

    goto :goto_35

    .line 43
    :cond_26
    sget-object p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->LOG_TAG:Ljava/lang/String;

    const-string v0, "OnChangeAutoRotateControl shouldn\'t receive rotationMode equals USER DEFINED"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_2d} :catch_16

    goto :goto_35

    .line 47
    :goto_2e
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Error on set auto rotate policy by listener change"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_35
    return-void
.end method
