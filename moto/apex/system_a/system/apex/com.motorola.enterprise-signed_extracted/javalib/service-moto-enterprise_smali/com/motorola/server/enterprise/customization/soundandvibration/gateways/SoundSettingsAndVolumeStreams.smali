.class public Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;
.super Ljava/lang/Object;
.source "SoundSettingsAndVolumeStreams.java"


# static fields
.field public static final globalSettings:Ljava/util/HashMap;

.field public static final secureSettings:Ljava/util/HashMap;

.field public static final systemSettings:Ljava/util/HashMap;


# instance fields
.field private final mAudioManager:Landroid/media/AudioManager;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->systemSettings:Ljava/util/HashMap;

    .line 36
    const-string v1, "lockscreen_sounds_enabled"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 35
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    const-string v1, "sound_effects_enabled"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 38
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    const-string v1, "dtmf_tone"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 41
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->secureSettings:Ljava/util/HashMap;

    .line 50
    const-string v1, "mount_play_not_snd"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 49
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-string v1, "charging_sounds_enabled"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 52
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->globalSettings:Ljava/util/HashMap;

    .line 61
    const-string v2, "power_sounds_enabled"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 60
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    const-string v2, "dock_sounds_enabled"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 63
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    const-string v2, "car_undock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 66
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    const-string v2, "car_dock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 69
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    const-string v2, "desk_dock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 72
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    const-string v2, "desk_undock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 75
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    const-string v2, "lock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 78
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    const-string v2, "unlock_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 81
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    const-string v2, "low_battery_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 84
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    const-string v2, "wireless_charging_started_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 87
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    const-string v2, "trusted_sound"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 90
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 93
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    .line 101
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    .line 102
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private applyVolumesStreams(IIIIIZ)V
    .registers 12

    .line 174
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 179
    invoke-direct {p0, p2, v2}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->validateStreamVolume(II)I

    move-result p2

    .line 180
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_f

    move v4, v2

    goto :goto_10

    :cond_f
    move v4, p2

    :goto_10
    invoke-virtual {v3, v2, v4, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 185
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_18

    move p2, v2

    :cond_18
    const/4 v4, 0x6

    invoke-virtual {v3, v4, p2, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const/4 p2, 0x2

    .line 190
    invoke-direct {p0, p3, p2}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->validateStreamVolume(II)I

    move-result p3

    .line 191
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_26

    move p3, v2

    :cond_26
    invoke-virtual {v3, p2, p3, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const/4 p2, 0x3

    .line 197
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->validateStreamVolume(II)I

    move-result p1

    .line 198
    iget-object p3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_33

    move p1, v2

    :cond_33
    invoke-virtual {p3, p2, p1, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const/4 p1, 0x4

    .line 204
    invoke-direct {p0, p5, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->validateStreamVolume(II)I

    move-result p2

    .line 205
    iget-object p3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_40

    move p2, v2

    :cond_40
    invoke-virtual {p3, p1, p2, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const/4 p1, 0x5

    .line 211
    invoke-direct {p0, p4, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->validateStreamVolume(II)I

    move-result p2

    .line 215
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    if-eqz p6, :cond_4d

    move p2, v2

    :cond_4d
    invoke-virtual {p0, p1, p2, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 219
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private setAllSoundSettings(I)V
    .registers 7

    .line 241
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 243
    sget-object v2, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->globalSettings:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 244
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v3, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_e

    .line 247
    :cond_24
    sget-object v2, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->secureSettings:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 248
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v3, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_2e

    .line 251
    :cond_44
    sget-object v2, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->systemSettings:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 252
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v3, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_4e

    .line 255
    :cond_64
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private setSoundSetting(Landroid/net/Uri;I)V
    .registers 5

    .line 114
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->globalSettings:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 115
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 117
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 115
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_41

    .line 120
    :cond_18
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->secureSettings:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 121
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    .line 122
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 123
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 121
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_41

    .line 127
    :cond_30
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mContext:Landroid/content/Context;

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->systemSettings:Ljava/util/HashMap;

    .line 129
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 127
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :goto_41
    return-void
.end method

.method private validateStreamVolume(II)I
    .registers 5

    .line 223
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, p2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    .line 224
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, p2}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v1

    if-lt p1, v1, :cond_11

    if-gt p1, v0, :cond_11

    return p1

    .line 228
    :cond_11
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p0, p2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public applyVolumesStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    .registers 9

    .line 137
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->getMediaVolume()I

    move-result v1

    .line 138
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->getCallVolume()I

    move-result v2

    .line 139
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->getRingVolume()I

    move-result v3

    .line 140
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->getNotificationVolume()I

    move-result v4

    .line 141
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->getAlarmVolume()I

    move-result v5

    .line 142
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isSoundMuted()Z

    move-result v6

    move-object v0, p0

    .line 136
    invoke-direct/range {v0 .. v6}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->applyVolumesStreams(IIIIIZ)V

    return-void
.end method

.method public disableAllSoundSettings()V
    .registers 2

    const/4 v0, 0x0

    .line 233
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->setAllSoundSettings(I)V

    return-void
.end method

.method public disableSoundSetting(Landroid/net/Uri;)V
    .registers 3

    const/4 v0, 0x0

    .line 110
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->setSoundSetting(Landroid/net/Uri;I)V

    return-void
.end method

.method public enableAllSoundSettings()V
    .registers 2

    const/4 v0, 0x1

    .line 237
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->setAllSoundSettings(I)V

    return-void
.end method

.method public enableSoundSetting(Landroid/net/Uri;)V
    .registers 3

    const/4 v0, 0x1

    .line 106
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->setSoundSetting(Landroid/net/Uri;I)V

    return-void
.end method

.method public safelyApplyVolumeStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    .registers 5

    .line 147
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 148
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 149
    invoke-static {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->from(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;

    move-result-object v1

    .line 155
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result v2

    if-nez v2, :cond_4a

    const/4 v2, 0x0

    .line 156
    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->setPolicyEnable(Z)V

    .line 157
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->buildDataString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 158
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    const/4 v2, 0x1

    .line 161
    :try_start_28
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->applyVolumesStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_3a

    .line 163
    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->setPolicyEnable(Z)V

    .line 164
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->buildDataString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 165
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_4d

    :catchall_3a
    move-exception p1

    .line 163
    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->setPolicyEnable(Z)V

    .line 164
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->buildDataString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSoundAndVibration:Ljava/lang/String;

    .line 165
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 166
    throw p1

    .line 168
    :cond_4a
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->applyVolumesStreams(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V

    :goto_4d
    return-void
.end method
