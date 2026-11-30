.class public Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;
.super Ljava/lang/Object;
.source "BrightnessChangedInteractor.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "BrightnessChangedInteractor"


# instance fields
.field private final mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    return-void
.end method

.method private getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->from(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p0

    return-object p0
.end method

.method private setBrightnessAccordingToPolicy()V
    .registers 4

    .line 33
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->getBrightnessModel()Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1c

    const/4 v0, 0x2

    if-eq v1, v0, :cond_16

    .line 48
    sget-object p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v0, "the brightness priority selected is unavailable."

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 43
    :cond_16
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessAutomatic(I)V

    goto :goto_26

    .line 37
    :cond_1c
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    .line 38
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result v0

    const/4 v1, 0x0

    .line 37
    invoke-virtual {p0, v0, v1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessManual(II)V

    :goto_26
    return-void
.end method


# virtual methods
.method public onBrightnessChanged()V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessChangedInteractor;->setBrightnessAccordingToPolicy()V

    return-void
.end method
