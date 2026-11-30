.class public Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;
.super Ljava/lang/Object;
.source "SoundAndVibrationPolicy.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

.field private final mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 31
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    new-instance v1, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-direct {v1, p1, p2}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    invoke-direct {v0, p1, p2, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    .line 37
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    new-instance v1, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-direct {v1, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, p2, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    .line 44
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->registerAndUnregisterListenersAsNeeded()V

    return-void
.end method

.method private getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;
    .registers 1

    .line 79
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 79
    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    return-object p0
.end method

.method private registerAndUnregisterListenersAsNeeded()V
    .registers 3

    .line 48
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V

    .line 50
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v1

    .line 49
    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    .line 52
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V

    .line 54
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    .line 53
    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    return-void
.end method


# virtual methods
.method public getSoundChangeListenerSingleton()Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;
    .registers 1

    .line 59
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    return-object p0
.end method

.method public getVibrationChangeListenerSingleton()Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    return-object p0
.end method

.method public isDndControlUserRestricted()Z
    .registers 2

    .line 73
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 74
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->isSoundControlUserRestricted()Z

    move-result v0

    if-nez v0, :cond_16

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->isVibrationControlUserRestricted()Z

    move-result p0

    if-eqz p0, :cond_18

    :cond_16
    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public isSoundControlUserRestricted()Z
    .registers 2

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 64
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public isVibrationControlUserRestricted()Z
    .registers 2

    .line 68
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 69
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundAndVibModel()Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditVibration()Z

    move-result p0

    if-nez p0, :cond_16

    const/4 p0, 0x1

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method
