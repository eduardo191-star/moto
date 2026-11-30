.class public Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;
.super Ljava/lang/Object;
.source "SoundChangedInteractor.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    return-void
.end method

.method private getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 54
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 53
    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    return-object p0
.end method

.method private setSoundSettingAccordingToPolicyState(Landroid/net/Uri;)V
    .registers 4

    .line 33
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 37
    :cond_b
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isSoundMuted()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 38
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->disableSoundSetting(Landroid/net/Uri;)V

    goto :goto_1c

    .line 40
    :cond_17
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->enableSoundSetting(Landroid/net/Uri;)V

    :goto_1c
    return-void
.end method


# virtual methods
.method public onSettingsChanged(Landroid/net/Uri;)V
    .registers 2

    .line 29
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->setSoundSettingAccordingToPolicyState(Landroid/net/Uri;)V

    return-void
.end method

.method public onVolumeStreamChanged()V
    .registers 3

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 49
    :cond_b
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->safelyApplyVolumeStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    return-void
.end method
