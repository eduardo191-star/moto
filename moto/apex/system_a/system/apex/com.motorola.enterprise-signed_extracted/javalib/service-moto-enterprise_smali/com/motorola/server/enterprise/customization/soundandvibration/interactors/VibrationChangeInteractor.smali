.class public Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;
.super Ljava/lang/Object;
.source "VibrationChangeInteractor.java"


# instance fields
.field private mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;)V
    .registers 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 21
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    return-void
.end method

.method private getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;
    .registers 1

    .line 40
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 41
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 40
    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    return-object p0
.end method

.method private setVibrationAccordingToPolicyState()V
    .registers 3

    .line 29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditVibration()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 32
    :cond_b
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isVibrationDisable()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 33
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->disableVibration()V

    goto :goto_1c

    .line 35
    :cond_17
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->enableVibration()V

    :goto_1c
    return-void
.end method


# virtual methods
.method public onVibrationChanged()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/VibrationChangeInteractor;->setVibrationAccordingToPolicyState()V

    return-void
.end method
