.class public Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;
.super Ljava/lang/Object;
.source "SetAutoRotate.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SetAutoRotate"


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

.method public constructor <init>(Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    .line 34
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    .line 35
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private saveSettingsPolicy(I)V
    .registers 3

    .line 65
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 67
    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAutoRotatePolicyType:I

    .line 69
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(I)V
    .registers 4

    .line 40
    const-string v0, "invalid rotationMode: "

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4c

    const/4 v1, 0x2

    if-eq p1, v1, :cond_41

    const/4 v1, 0x3

    if-ne p1, v1, :cond_18

    .line 50
    :try_start_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;->unregisterListener()V

    .line 51
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->resetAutoRotate()V

    goto :goto_56

    :catch_16
    move-exception p0

    goto :goto_5a

    .line 54
    :cond_18
    sget-object p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_41
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->disableAutoRotate()V

    .line 47
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;->registerListener()V

    goto :goto_56

    .line 42
    :cond_4c
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mScreenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;->enableAutoRotate()V

    .line 43
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->mAutoRotationListener:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;

    invoke-interface {v0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;->registerListener()V

    .line 58
    :goto_56
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->saveSettingsPolicy(I)V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_59} :catch_16

    goto :goto_61

    .line 60
    :goto_5a
    sget-object p1, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/SetAutoRotate;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Error on set auto rotate policy"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_61
    return-void
.end method
