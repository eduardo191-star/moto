.class public Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;
.super Ljava/lang/Object;
.source "SoundAndVibSetPolicyInteractor.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SoundAndVibSetPolicyInteractor"


# instance fields
.field private final mListenToSoundChangesInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

.field private final mListenToVibrationChangeInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;

.field private mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

.field private final mSoundSettingsAndVolumeStreams:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

.field private final mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V
    .registers 6

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 42
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundSettingsAndVolumeStreams:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    .line 44
    new-instance p2, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    .line 45
    new-instance p2, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;

    .line 46
    new-instance p1, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

    invoke-direct {p1, p3}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToSoundChangesInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

    .line 47
    new-instance p1, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

    invoke-direct {p1, p4}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToVibrationChangeInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

    return-void
.end method

.method private applySoundSettings()V
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isSoundMuted()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 96
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundSettingsAndVolumeStreams:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->disableAllSoundSettings()V

    goto :goto_13

    .line 98
    :cond_e
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundSettingsAndVolumeStreams:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->enableAllSoundSettings()V

    :goto_13
    return-void
.end method

.method private enforce()V
    .registers 3

    .line 83
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Policy enabled, enforcing..."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->setSounds()V

    .line 85
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->setVibration()V

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->savePolicyData()V

    return-void
.end method

.method private isNewValuesSameAsOld(Landroid/os/Bundle;)Z
    .registers 2

    .line 119
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 120
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->buildDataString()Ljava/lang/String;

    move-result-object p1

    .line 122
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private release()V
    .registers 3

    .line 76
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "policy disabled, releasing..."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 78
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 79
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private savePolicyData()V
    .registers 3

    .line 111
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Saving sound and vibration data... "

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->buildDataString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 114
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setSounds()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundSettingsAndVolumeStreams:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->safelyApplyVolumeStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    .line 91
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->applySoundSettings()V

    return-void
.end method

.method private setVibration()V
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isVibrationDisable()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 104
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->disableVibration()V

    goto :goto_13

    .line 106
    :cond_e
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mVibrationSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/VibrationSettings;->enableVibration()V

    :goto_13
    return-void
.end method


# virtual methods
.method public setPolicy(Landroid/os/Bundle;)V
    .registers 4

    .line 52
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Set() ->  setting sound and vibration policy"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v1

    iput-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    .line 56
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->isNewValuesSameAsOld(Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 57
    const-string p0, "new inputs are same as old values"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 61
    :cond_19
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result p1

    if-eqz p1, :cond_2f

    .line 62
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToSoundChangesInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->unregisterFromAll()V

    .line 63
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToVibrationChangeInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->unregisterFromAll()V

    .line 64
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->enforce()V

    goto :goto_32

    .line 66
    :cond_2f
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->release()V

    .line 69
    :goto_32
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToSoundChangesInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    .line 70
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mListenToVibrationChangeInteractor:Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    .line 72
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->mSoundAndVibModel:Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/PolicyChangeNotifier;->notifyChange(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    return-void
.end method
