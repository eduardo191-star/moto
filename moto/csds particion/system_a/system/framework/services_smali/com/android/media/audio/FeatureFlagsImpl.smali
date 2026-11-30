.class public final Lcom/android/media/audio/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/media/audio/FeatureFlags;


# static fields
.field private static media_audio_is_cached:Z

.field private static musicFxEdgeToEdge:Z

.field private static stereoSpatialization:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->media_audio_is_cached:Z

    .line 10
    const/4 v1, 0x1

    sput-boolean v1, Lcom/android/media/audio/FeatureFlagsImpl;->musicFxEdgeToEdge:Z

    .line 11
    sput-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->stereoSpatialization:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private load_overrides_media_audio()V
    .registers 5

    .line 15
    :try_start_0
    const-string/jumbo v0, "media_audio"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 16
    .local v0, "properties":Landroid/provider/DeviceConfig$Properties;
    const-string v2, "com.android.media.audio.music_fx_edge_to_edge"

    .line 17
    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/media/audio/FeatureFlagsImpl;->musicFxEdgeToEdge:Z

    .line 18
    const-string v2, "com.android.media.audio.stereo_spatialization"

    .line 19
    invoke-virtual {v0, v2, v1}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/media/audio/FeatureFlagsImpl;->stereoSpatialization:Z
    :try_end_1b
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_1b} :catch_1f

    .line 29
    .end local v0    # "properties":Landroid/provider/DeviceConfig$Properties;
    nop

    .line 30
    sput-boolean v3, Lcom/android/media/audio/FeatureFlagsImpl;->media_audio_is_cached:Z

    .line 31
    return-void

    .line 20
    :catch_1f
    move-exception v0

    .line 21
    .local v0, "e":Ljava/lang/NullPointerException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Cannot read value from namespace media_audio from DeviceConfig. It could be that the code using flag executed before SettingsProvider initialization. Please use fixed read-only flag by adding is_fixed_read_only: true in flag declaration."

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public absVolumeIndexFix()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public alarmMinVolumeZero()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public asDeviceConnectionFailure()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 51
    const/4 v0, 0x0

    return v0
.end method

.method public audioserverPermissions()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 58
    const/4 v0, 0x0

    return v0
.end method

.method public bluetoothMacAddressAnonymization()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method public disablePrescaleAbsoluteVolume()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 72
    const/4 v0, 0x1

    return v0
.end method

.method public dsaOverBtLeAudio()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 79
    const/4 v0, 0x1

    return v0
.end method

.method public musicFxEdgeToEdge()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 86
    sget-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->media_audio_is_cached:Z

    if-nez v0, :cond_7

    .line 87
    invoke-direct {p0}, Lcom/android/media/audio/FeatureFlagsImpl;->load_overrides_media_audio()V

    .line 89
    :cond_7
    sget-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->musicFxEdgeToEdge:Z

    return v0
.end method

.method public portToPiidSimplification()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 96
    const/4 v0, 0x0

    return v0
.end method

.method public replaceStreamBtSco()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public ringerModeAffectsAlarm()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 110
    const/4 v0, 0x1

    return v0
.end method

.method public setStreamVolumeOrder()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 117
    const/4 v0, 0x1

    return v0
.end method

.method public spatializerOffload()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 124
    const/4 v0, 0x0

    return v0
.end method

.method public spatializerUpmix()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 131
    const/4 v0, 0x0

    return v0
.end method

.method public stereoSpatialization()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 138
    sget-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->media_audio_is_cached:Z

    if-nez v0, :cond_7

    .line 139
    invoke-direct {p0}, Lcom/android/media/audio/FeatureFlagsImpl;->load_overrides_media_audio()V

    .line 141
    :cond_7
    sget-boolean v0, Lcom/android/media/audio/FeatureFlagsImpl;->stereoSpatialization:Z

    return v0
.end method

.method public vgsVssSyncMuteOrder()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 148
    const/4 v0, 0x1

    return v0
.end method

.method public volumeRefactoring()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 155
    const/4 v0, 0x0

    return v0
.end method
