.class public Lcom/android/server/audio/SoundDoseHelper;
.super Ljava/lang/Object;
.source "SoundDoseHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;
    }
.end annotation


# static fields
.field static final ACTION_CHECK_MUSIC_ACTIVE:Ljava/lang/String; = "com.android.server.audio.action.CHECK_MUSIC_ACTIVE"

.field private static final CSD_WARNING_TIMEOUT_MS_ACCUMULATION_START:I = -0x1

.field private static final CSD_WARNING_TIMEOUT_MS_DOSE_1X:I = 0x1b58

.field private static final CSD_WARNING_TIMEOUT_MS_DOSE_5X:I = 0x1388

.field private static final CSD_WARNING_TIMEOUT_MS_MOMENTARY_EXPOSURE:I = 0x1388

.field private static final GLOBAL_TIME_OFFSET_UNINITIALIZED:J = -0x1L

.field private static final MAX_NUMBER_OF_CACHED_RECORDS:I = 0x28f

.field private static final MAX_RECORDS_STRING_LENGTH:I = 0x32

.field private static final MAX_SETTINGS_LENGTH:I = 0x8000

.field private static final MOMENTARY_EXPOSURE_TIMEOUT_MS:I = 0x44aa200

.field private static final MOMENTARY_EXPOSURE_TIMEOUT_UNINITIALIZED:I = -0x1

.field static final MSG_CONFIGURE_SAFE_MEDIA:I = 0x3e9

.field static final MSG_CONFIGURE_SAFE_MEDIA_FORCED:I = 0x3ea

.field static final MSG_CSD_UPDATE_ATTENUATION:I = 0x3ee

.field static final MSG_LOWER_VOLUME_TO_RS1:I = 0x3ef

.field static final MSG_PERSIST_CSD_VALUES:I = 0x3ed

.field static final MSG_PERSIST_MUSIC_ACTIVE_MS:I = 0x3ec

.field static final MSG_PERSIST_SAFE_VOLUME_STATE:I = 0x3eb

.field private static final MUSIC_ACTIVE_POLL_PERIOD_MS:I = 0xea60

.field private static final PERSIST_CSD_RECORD_FIELD_SEPARATOR:Ljava/lang/String; = ","

.field private static final PERSIST_CSD_RECORD_SEPARATOR:Ljava/lang/String; = "\\|"

.field private static final PERSIST_CSD_RECORD_SEPARATOR_CHAR:Ljava/lang/String; = "|"

.field private static final REQUEST_CODE_CHECK_MUSIC_ACTIVE:I = 0x1

.field private static final SAFE_MEDIA_VOLUME_ACTIVE:I = 0x3

.field private static final SAFE_MEDIA_VOLUME_DISABLED:I = 0x1

.field private static final SAFE_MEDIA_VOLUME_INACTIVE:I = 0x2

.field private static final SAFE_MEDIA_VOLUME_NOT_CONFIGURED:I = 0x0

.field private static final SAFE_MEDIA_VOLUME_UNINITIALIZED:I = -0x1

.field private static final SAFE_VOLUME_CONFIGURE_TIMEOUT_MS:I = 0x7530

.field private static final SYSTEM_PROPERTY_SAFEMEDIA_BYPASS:Ljava/lang/String; = "audio.safemedia.bypass"

.field private static final SYSTEM_PROPERTY_SAFEMEDIA_CSD_FORCE:Ljava/lang/String; = "audio.safemedia.csd.force"

.field private static final SYSTEM_PROPERTY_SAFEMEDIA_FORCE:Ljava/lang/String; = "audio.safemedia.force"

.field private static final TAG:Ljava/lang/String; = "AS.SoundDoseHelper"

.field private static final UNSAFE_VOLUME_MUSIC_ACTIVE_MS_MAX:I = 0x44aa200


# instance fields
.field private final IS_FACTORY_PROP:Z

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAudioService:Lcom/android/server/audio/AudioService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mCachedAudioDeviceCategories:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/media/ISoundDose$AudioDeviceCategory;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mCsdAsAFeatureLock:Ljava/lang/Object;

.field private final mCsdStateLock:Ljava/lang/Object;

.field private mCurrentCsd:F
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation
.end field

.field private final mDoseRecords:Ljava/util/List;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/SoundDoseRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mGlobalTimeOffsetInSecs:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation
.end field

.field private mIsCsdAsAFeatureAvailable:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdAsAFeatureLock"
        }
    .end annotation
.end field

.field private mIsCsdAsAFeatureEnabled:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdAsAFeatureLock"
        }
    .end annotation
.end field

.field private mLastMomentaryExposureTimeMs:J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation
.end field

.field private mLastMusicActiveTimeMs:J

.field private final mLogger:Lcom/android/server/utils/EventLogger;

.field private mMcc:I

.field private mMusicActiveIntent:Landroid/app/PendingIntent;

.field private mMusicActiveMs:I

.field private mNextCsdWarning:F
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation
.end field

.field private mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

.field private mSafeMediaVolumeDbfs:F

.field private final mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

.field private mSafeMediaVolumeIndex:I

.field private mSafeMediaVolumeState:I

.field private final mSafeMediaVolumeStateLock:Ljava/lang/Object;

.field private final mSettings:Lcom/android/server/audio/SettingsAdapter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/media/ISoundDose;",
            ">;"
        }
    .end annotation
.end field

.field private final mSoundDoseCallback:Landroid/media/ISoundDoseCallback$Stub;

.field private final mVolumeController:Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$-eyX7mXE3YxFQvwPH19lwSCuwYk(Landroid/media/SoundDoseRecord;Landroid/media/SoundDoseRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->lambda$updateSoundDoseRecords_l$0(Landroid/media/SoundDoseRecord;Landroid/media/SoundDoseRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$-sBXj5AnMnsGb4USPhlqVokq-ZE(JLjava/lang/String;)Landroid/media/SoundDoseRecord;
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/audio/SoundDoseHelper;->lambda$persistedStringToRecordList$2(JLjava/lang/String;)Landroid/media/SoundDoseRecord;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rggneTbRzo8AfgNHvHRz9NFr10o(Lcom/android/server/audio/SoundDoseHelper;Landroid/media/SoundDoseRecord;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->lambda$onPersistSoundDoseRecords$1(Landroid/media/SoundDoseRecord;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAudioService(Lcom/android/server/audio/SoundDoseHelper;)Lcom/android/server/audio/AudioService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCsdStateLock(Lcom/android/server/audio/SoundDoseHelper;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentCsd(Lcom/android/server/audio/SoundDoseHelper;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnableCsd(Lcom/android/server/audio/SoundDoseHelper;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastMomentaryExposureTimeMs(Lcom/android/server/audio/SoundDoseHelper;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMomentaryExposureTimeMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmLogger(Lcom/android/server/audio/SoundDoseHelper;)Lcom/android/server/utils/EventLogger;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLogger:Lcom/android/server/utils/EventLogger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNextCsdWarning(Lcom/android/server/audio/SoundDoseHelper;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVolumeController(Lcom/android/server/audio/SoundDoseHelper;)Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/SoundDoseHelper;->mVolumeController:Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentCsd(Lcom/android/server/audio/SoundDoseHelper;F)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastMomentaryExposureTimeMs(Lcom/android/server/audio/SoundDoseHelper;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMomentaryExposureTimeMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNextCsdWarning(Lcom/android/server/audio/SoundDoseHelper;F)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTimeoutMsForWarning(Lcom/android/server/audio/SoundDoseHelper;I)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->getTimeoutMsForWarning(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateSoundDoseRecords_l(Lcom/android/server/audio/SoundDoseHelper;[Landroid/media/SoundDoseRecord;F)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/audio/SoundDoseHelper;->updateSoundDoseRecords_l([Landroid/media/SoundDoseRecord;F)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/audio/AudioService;Landroid/content/Context;Lcom/android/server/audio/AudioService$AudioHandler;Lcom/android/server/audio/SettingsAdapter;Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;)V
    .registers 10
    .param p1, "audioService"    # Lcom/android/server/audio/AudioService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "audioHandler"    # Lcom/android/server/audio/AudioService$AudioHandler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "settings"    # Lcom/android/server/audio/SettingsAdapter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "volumeController"    # Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 318
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    const-string/jumbo v0, "ro.odm.factory_mode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/audio/SoundDoseHelper;->IS_FACTORY_PROP:Z

    .line 163
    new-instance v0, Lcom/android/server/utils/EventLogger;

    const/16 v2, 0x1e

    const-string v3, "CSD updates"

    invoke-direct {v0, v2, v3}, Lcom/android/server/utils/EventLogger;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLogger:Lcom/android/server/utils/EventLogger;

    .line 166
    iput v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMcc:I

    .line 168
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    .line 194
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    .line 200
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    .line 201
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    .line 209
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 211
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 213
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    .line 215
    iput-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureAvailable:Z

    .line 218
    iput-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCachedAudioDeviceCategories:Ljava/util/ArrayList;

    .line 224
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    .line 226
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    .line 228
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    .line 231
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMomentaryExposureTimeMs:J

    .line 235
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    .line 237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    .line 242
    iput-wide v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    .line 247
    new-instance v0, Lcom/android/server/audio/SoundDoseHelper$1;

    invoke-direct {v0, p0}, Lcom/android/server/audio/SoundDoseHelper$1;-><init>(Lcom/android/server/audio/SoundDoseHelper;)V

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDoseCallback:Landroid/media/ISoundDoseCallback$Stub;

    .line 319
    iput-object p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 320
    iput-object p3, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    .line 321
    iput-object p4, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    .line 322
    iput-object p5, p0, Lcom/android/server/audio/SoundDoseHelper;->mVolumeController:Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;

    .line 324
    iput-object p2, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    .line 326
    invoke-virtual {p0}, Lcom/android/server/audio/SoundDoseHelper;->initSafeVolumes()V

    .line 328
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    invoke-virtual {p1}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "audio_safe_volume_state"

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/server/audio/SettingsAdapter;->getGlobalInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    .line 334
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10e0100

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeIndex:I

    .line 337
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDoseCallback:Landroid/media/ISoundDoseCallback$Stub;

    invoke-static {v1}, Landroid/media/AudioSystem;->getSoundDoseInterface(Landroid/media/ISoundDoseCallback;)Landroid/media/ISoundDose;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 339
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->initCsd()V

    .line 341
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAlarmManager:Landroid/app/AlarmManager;

    .line 343
    return-void
.end method

.method private cancelMusicActiveCheck()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSafeMediaVolumeStateLock"
        }
    .end annotation

    .line 1115
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_e

    .line 1116
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 1117
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    .line 1119
    :cond_e
    return-void
.end method

.method private checkSafeMediaVolume_l(III)Z
    .registers 7
    .param p1, "streamType"    # I
    .param p2, "index"    # I
    .param p3, "device"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSafeMediaVolumeStateLock"
        }
    .end annotation

    .line 670
    iget-boolean v0, p0, Lcom/android/server/audio/SoundDoseHelper;->IS_FACTORY_PROP:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 671
    return v1

    .line 674
    :cond_6
    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1f

    sget-object v0, Lcom/android/server/audio/AudioService;->mStreamVolumeAlias:[I

    aget v0, v0, p1

    if-ne v0, v2, :cond_1f

    .line 676
    invoke-virtual {p0, p3}, Lcom/android/server/audio/SoundDoseHelper;->safeDevicesContains(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 677
    invoke-virtual {p0, p3}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeIndex(I)I

    move-result v0

    if-le p2, v0, :cond_1f

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    nop

    .line 674
    :goto_20
    return v1
.end method

.method private static convertToBootTime(JJ)J
    .registers 6
    .param p0, "globalTimeInSecs"    # J
    .param p2, "globalTimeOffsetInSecs"    # J

    .line 1267
    sub-long v0, p0, p2

    return-wide v0
.end method

.method private static convertToGlobalTime(JJ)J
    .registers 6
    .param p0, "bootTimeInSecs"    # J
    .param p2, "globalTimeOffsetInSecs"    # J

    .line 1263
    add-long v0, p0, p2

    return-wide v0
.end method

.method private getSafeDeviceMediaVolumeIndex(I)I
    .registers 8
    .param p1, "deviceType"    # I

    .line 1127
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_21

    .line 1129
    const/16 v0, 0x8

    if-eq p1, v0, :cond_17

    const/4 v0, 0x4

    if-eq p1, v0, :cond_17

    const/16 v0, 0x80

    if-eq p1, v0, :cond_17

    const/16 v0, 0x100

    if-ne p1, v0, :cond_18

    :cond_17
    goto :goto_1e

    .line 1140
    :cond_18
    const/high16 v0, 0x4000000

    if-eq p1, v0, :cond_21

    .line 1141
    const/4 v0, -0x1

    return v0

    .line 1137
    :goto_1e
    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeIndex:I

    return v0

    .line 1146
    :cond_21
    sget-object v0, Lcom/android/server/audio/AudioService;->MIN_STREAM_VOLUME:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    .line 1147
    .local v0, "min":I
    sget-object v2, Lcom/android/server/audio/AudioService;->MAX_STREAM_VOLUME:[I

    aget v2, v2, v1

    .line 1149
    .local v2, "max":I
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x10e0101

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    iput v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDbfs:F

    .line 1152
    :goto_3d
    sub-int v3, v2, v0

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_67

    .line 1153
    add-int v3, v2, v0

    div-int/lit8 v3, v3, 0x2

    .line 1154
    .local v3, "index":I
    invoke-static {v1, v3, p1}, Landroid/media/AudioSystem;->getStreamVolumeDB(III)F

    move-result v4

    .line 1156
    .local v4, "gainDB":F
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_55

    .line 1158
    goto :goto_67

    .line 1159
    :cond_55
    iget v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDbfs:F

    cmpl-float v5, v4, v5

    if-nez v5, :cond_5d

    .line 1160
    move v0, v3

    .line 1161
    goto :goto_67

    .line 1162
    :cond_5d
    iget v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDbfs:F

    cmpg-float v5, v4, v5

    if-gez v5, :cond_65

    .line 1163
    move v0, v3

    goto :goto_66

    .line 1165
    :cond_65
    move v2, v3

    .line 1167
    .end local v3    # "index":I
    .end local v4    # "gainDB":F
    :goto_66
    goto :goto_3d

    .line 1168
    :cond_67
    :goto_67
    mul-int/lit8 v1, v0, 0xa

    return v1
.end method

.method private getTimeoutMsForWarning(I)I
    .registers 6
    .param p1, "csdWarning"    # I

    .line 1082
    const/16 v0, 0x1388

    const/4 v1, -0x1

    packed-switch p1, :pswitch_data_28

    .line 1092
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid CSD warning "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    const-string v3, "AS.SoundDoseHelper"

    invoke-static {v3, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1093
    return v1

    .line 1090
    :pswitch_22
    return v1

    .line 1088
    :pswitch_23
    return v0

    .line 1086
    :pswitch_24
    return v0

    .line 1084
    :pswitch_25
    const/16 v0, 0x1b58

    return v0

    :pswitch_data_28
    .packed-switch 0x1
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
    .end packed-switch
.end method

.method private initCsd()V
    .registers 9

    .line 926
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 927
    .local v0, "soundDose":Landroid/media/ISoundDose;
    if-nez v0, :cond_12

    .line 928
    const-string v1, "AS.SoundDoseHelper"

    const-string v2, "ISoundDose instance is null."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    return-void

    .line 933
    :cond_12
    :try_start_12
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-interface {v0, v1}, Landroid/media/ISoundDose;->setCsdEnabled(Z)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_1b} :catch_1c

    .line 936
    goto :goto_24

    .line 934
    :catch_1c
    move-exception v1

    .line 935
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "AS.SoundDoseHelper"

    const-string v3, "Cannot disable CSD"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 938
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_24
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 939
    return-void

    .line 942
    :cond_2d
    const-string v1, "AS.SoundDoseHelper"

    const-string v2, "Initializing sound dose"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    const/4 v1, 0x0

    :try_start_35
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCachedAudioDeviceCategories:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_52

    .line 946
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCachedAudioDeviceCategories:Ljava/util/ArrayList;

    new-array v3, v1, [Landroid/media/ISoundDose$AudioDeviceCategory;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/ISoundDose$AudioDeviceCategory;

    invoke-interface {v0, v2}, Landroid/media/ISoundDose;->initCachedAudioDeviceCategories([Landroid/media/ISoundDose$AudioDeviceCategory;)V

    .line 948
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCachedAudioDeviceCategories:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_4f} :catch_50

    goto :goto_52

    .line 950
    :catch_50
    move-exception v2

    goto :goto_53

    .line 952
    :cond_52
    :goto_52
    goto :goto_5b

    .line 950
    :goto_53
    nop

    .line 951
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "AS.SoundDoseHelper"

    const-string v4, "Exception while initializing the cached audio device categories"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 954
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_5b
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    monitor-enter v2

    .line 955
    :try_start_5e
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 956
    invoke-virtual {v4}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "audio_safe_csd_as_a_feature_enabled"

    .line 955
    const/4 v6, -0x2

    invoke-virtual {v3, v4, v5, v1, v6}, Lcom/android/server/audio/SettingsAdapter;->getSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v3

    if-eqz v3, :cond_71

    const/4 v3, 0x1

    goto :goto_72

    :cond_71
    move v3, v1

    :goto_72
    iput-boolean v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    .line 959
    monitor-exit v2
    :try_end_75
    .catchall {:try_start_5e .. :try_end_75} :catchall_cc

    .line 961
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v3

    .line 962
    :try_start_78
    iget-wide v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    const-wide/16 v6, -0x1

    cmp-long v2, v4, v6

    if-nez v2, :cond_8c

    .line 963
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    iput-wide v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    goto :goto_8c

    .line 982
    :catchall_8a
    move-exception v1

    goto :goto_ca

    .line 966
    :cond_8c
    :goto_8c
    iget v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    .line 968
    .local v2, "prevCsd":F
    const-string v4, "audio_safe_csd_current_value"

    const/4 v5, 0x0

    invoke-direct {p0, v4, v5}, Lcom/android/server/audio/SoundDoseHelper;->parseGlobalSettingFloat(Ljava/lang/String;F)F

    move-result v4

    iput v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    .line 970
    iget v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    cmpl-float v4, v4, v2

    if-eqz v4, :cond_c5

    .line 971
    const-string v4, "audio_safe_csd_next_warning"

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v4, v5}, Lcom/android/server/audio/SoundDoseHelper;->parseGlobalSettingFloat(Ljava/lang/String;F)F

    move-result v4

    iput v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    .line 973
    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 974
    invoke-virtual {v5}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "audio_safe_csd_dose_records"

    invoke-virtual {v4, v5, v6}, Lcom/android/server/audio/SettingsAdapter;->getGlobalString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-wide v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    .line 973
    invoke-static {v4, v5, v6}, Lcom/android/server/audio/SoundDoseHelper;->persistedStringToRecordList(Ljava/lang/String;J)Ljava/util/List;

    move-result-object v4

    .line 977
    .local v4, "records":Ljava/util/List;, "Ljava/util/List<Landroid/media/SoundDoseRecord;>;"
    if-eqz v4, :cond_c5

    .line 978
    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 979
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->sanitizeDoseRecords_l()V

    .line 982
    .end local v2    # "prevCsd":F
    .end local v4    # "records":Ljava/util/List;, "Ljava/util/List<Landroid/media/SoundDoseRecord;>;"
    :cond_c5
    monitor-exit v3
    :try_end_c6
    .catchall {:try_start_78 .. :try_end_c6} :catchall_8a

    .line 984
    invoke-virtual {p0, v1}, Lcom/android/server/audio/SoundDoseHelper;->reset(Z)V

    .line 985
    return-void

    .line 982
    :goto_ca
    :try_start_ca
    monitor-exit v3
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_8a

    throw v1

    .line 959
    :catchall_cc
    move-exception v1

    :try_start_cd
    monitor-exit v2
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_cc

    throw v1
.end method

.method private synthetic lambda$onPersistSoundDoseRecords$1(Landroid/media/SoundDoseRecord;)Ljava/lang/String;
    .registers 4
    .param p1, "record"    # Landroid/media/SoundDoseRecord;

    .line 1248
    iget-wide v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    invoke-static {p1, v0, v1}, Lcom/android/server/audio/SoundDoseHelper;->recordToPersistedString(Landroid/media/SoundDoseRecord;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$persistedStringToRecordList$2(JLjava/lang/String;)Landroid/media/SoundDoseRecord;
    .registers 4
    .param p0, "globalTimeOffsetInSecs"    # J
    .param p2, "record"    # Ljava/lang/String;

    .line 1276
    invoke-static {p2, p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->persistedStringToRecord(Ljava/lang/String;J)Landroid/media/SoundDoseRecord;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$updateSoundDoseRecords_l$0(Landroid/media/SoundDoseRecord;Landroid/media/SoundDoseRecord;)Z
    .registers 6
    .param p0, "record"    # Landroid/media/SoundDoseRecord;
    .param p1, "r"    # Landroid/media/SoundDoseRecord;

    .line 1198
    iget v0, p1, Landroid/media/SoundDoseRecord;->value:F

    iget v1, p0, Landroid/media/SoundDoseRecord;->value:F

    neg-float v1, v1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_21

    iget-wide v0, p1, Landroid/media/SoundDoseRecord;->timestamp:J

    iget-wide v2, p0, Landroid/media/SoundDoseRecord;->timestamp:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_21

    iget v0, p1, Landroid/media/SoundDoseRecord;->averageMel:F

    iget v1, p0, Landroid/media/SoundDoseRecord;->averageMel:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_21

    iget v0, p1, Landroid/media/SoundDoseRecord;->duration:I

    iget v1, p0, Landroid/media/SoundDoseRecord;->duration:I

    if-ne v0, v1, :cond_21

    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    return v0
.end method

.method private onConfigureSafeMedia(ZLjava/lang/String;)V
    .registers 7
    .param p1, "force"    # Z
    .param p2, "caller"    # Ljava/lang/String;

    .line 988
    invoke-direct {p0, p2}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdEnabled(Ljava/lang/String;)V

    .line 990
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 991
    :try_start_6
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->mcc:I

    .line 992
    .local v1, "mcc":I
    iget v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mMcc:I

    if-ne v2, v1, :cond_1c

    iget v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mMcc:I

    if-nez v2, :cond_38

    if-eqz p1, :cond_38

    :cond_1c
    goto :goto_1f

    .line 1001
    .end local v1    # "mcc":I
    :catchall_1d
    move-exception v1

    goto :goto_3a

    .line 993
    .restart local v1    # "mcc":I
    :goto_1f
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0100

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0xa

    iput v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeIndex:I

    .line 995
    invoke-virtual {p0}, Lcom/android/server/audio/SoundDoseHelper;->initSafeMediaVolumeIndex()V

    .line 997
    invoke-direct {p0, p2}, Lcom/android/server/audio/SoundDoseHelper;->updateSafeMediaVolume_l(Ljava/lang/String;)V

    .line 999
    iput v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMcc:I

    .line 1001
    .end local v1    # "mcc":I
    :cond_38
    monitor-exit v0

    .line 1002
    return-void

    .line 1001
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_6 .. :try_end_3b} :catchall_1d

    throw v1
.end method

.method private onLowerVolumeToRs1()V
    .registers 13

    .line 1328
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLogger:Lcom/android/server/utils/EventLogger;

    invoke-static {}, Lcom/android/server/audio/AudioServiceEvents$SoundDoseEvent;->getLowerVolumeToRs1Event()Lcom/android/server/audio/AudioServiceEvents$SoundDoseEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 1329
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 1330
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 1329
    invoke-virtual {v0, v1, v2}, Lcom/android/server/audio/AudioService;->getDevicesForAttributesInt(Landroid/media/AudioAttributes;Z)Ljava/util/ArrayList;

    move-result-object v0

    .line 1333
    .local v0, "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2f

    .line 1334
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioDeviceAttributes;

    .line 1335
    .local v1, "ada":Landroid/media/AudioDeviceAttributes;
    invoke-virtual {v1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v2

    .local v2, "nativeDeviceType":I
    goto :goto_3a

    .line 1337
    .end local v1    # "ada":Landroid/media/AudioDeviceAttributes;
    .end local v2    # "nativeDeviceType":I
    :cond_2f
    const/high16 v2, 0x4000000

    .line 1338
    .restart local v2    # "nativeDeviceType":I
    new-instance v1, Landroid/media/AudioDeviceAttributes;

    const/high16 v3, 0x4000000

    const-string v4, ""

    invoke-direct {v1, v3, v4}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    .line 1340
    .restart local v1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_3a
    invoke-virtual {p0, v2}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeIndex(I)I

    move-result v11

    .line 1341
    .local v11, "index":I
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    div-int/lit8 v5, v11, 0xa

    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    .line 1342
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v8

    .line 1341
    const/4 v4, 0x3

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v7, v1

    invoke-virtual/range {v3 .. v10}, Lcom/android/server/audio/AudioService;->setStreamVolumeWithAttributionInt(IIILandroid/media/AudioDeviceAttributes;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1344
    return-void
.end method

.method private onPersistSafeVolumeState(I)V
    .registers 5
    .param p1, "state"    # I

    .line 1172
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "audio_safe_volume_state"

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/server/audio/SettingsAdapter;->putGlobalInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1175
    return-void
.end method

.method private onPersistSoundDoseRecords()V
    .registers 7

    .line 1234
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1235
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_17

    .line 1236
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mGlobalTimeOffsetInSecs:J

    goto :goto_17

    .line 1251
    :catchall_15
    move-exception v1

    goto :goto_68

    .line 1239
    :cond_17
    :goto_17
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "audio_safe_csd_current_value"

    iget v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    .line 1241
    invoke-static {v4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v4

    .line 1239
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/audio/SettingsAdapter;->putGlobalString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1242
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "audio_safe_csd_next_warning"

    iget v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    .line 1244
    invoke-static {v4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v4

    .line 1242
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/audio/SettingsAdapter;->putGlobalString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1245
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "audio_safe_csd_dose_records"

    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    .line 1247
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/audio/SoundDoseHelper;)V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    const-string/jumbo v5, "|"

    .line 1250
    invoke-static {v5}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v5

    .line 1249
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1245
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/audio/SettingsAdapter;->putGlobalString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1251
    monitor-exit v0

    .line 1252
    return-void

    .line 1251
    :goto_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_3 .. :try_end_69} :catchall_15

    throw v1
.end method

.method private parseGlobalSettingFloat(Ljava/lang/String;F)F
    .registers 8
    .param p1, "audioSafeCsdCurrentValue"    # Ljava/lang/String;
    .param p2, "defaultValue"    # F

    .line 1308
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/android/server/audio/SettingsAdapter;->getGlobalString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1310
    .local v0, "stringValue":Ljava/lang/String;
    const-string v1, "AS.SoundDoseHelper"

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    :cond_16
    goto :goto_33

    .line 1317
    :cond_17
    :try_start_17
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_1b
    .catch Ljava/lang/NumberFormatException; {:try_start_17 .. :try_end_1b} :catch_1c

    .line 1321
    .local v1, "value":F
    goto :goto_32

    .line 1318
    .end local v1    # "value":F
    :catch_1c
    move-exception v2

    .line 1319
    .local v2, "e":Ljava/lang/NumberFormatException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error parsing float from settings "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1320
    move v1, p2

    .line 1323
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    .restart local v1    # "value":F
    :goto_32
    return v1

    .line 1311
    .end local v1    # "value":F
    :goto_33
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No value stored in settings "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    return p2
.end method

.method private static persistedStringToRecord(Ljava/lang/String;J)Landroid/media/SoundDoseRecord;
    .registers 10
    .param p0, "record"    # Ljava/lang/String;
    .param p1, "globalTimeOffsetInSecs"    # J

    .line 1283
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    :cond_9
    goto :goto_71

    .line 1286
    :cond_a
    const-string v1, ","

    invoke-static {p0, v1}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1287
    .local v1, "fields":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x4

    const-string v4, "AS.SoundDoseHelper"

    if-eq v2, v3, :cond_2c

    .line 1288
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expecting 4 fields for a SoundDoseRecord, parsed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1289
    return-object v0

    .line 1292
    :cond_2c
    new-instance v2, Landroid/media/SoundDoseRecord;

    invoke-direct {v2}, Landroid/media/SoundDoseRecord;-><init>()V

    .line 1294
    .local v2, "sdRecord":Landroid/media/SoundDoseRecord;
    const/4 v3, 0x0

    :try_start_32
    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6, p1, p2}, Lcom/android/server/audio/SoundDoseHelper;->convertToBootTime(JJ)J

    move-result-wide v5

    iput-wide v5, v2, Landroid/media/SoundDoseRecord;->timestamp:J

    .line 1296
    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v2, Landroid/media/SoundDoseRecord;->duration:I

    .line 1297
    const/4 v3, 0x2

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    iput v3, v2, Landroid/media/SoundDoseRecord;->value:F

    .line 1298
    const/4 v3, 0x3

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    iput v3, v2, Landroid/media/SoundDoseRecord;->averageMel:F
    :try_end_59
    .catch Ljava/lang/NumberFormatException; {:try_start_32 .. :try_end_59} :catch_5b

    .line 1302
    nop

    .line 1304
    return-object v2

    .line 1299
    :catch_5b
    move-exception v3

    .line 1300
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to parse persisted SoundDoseRecord: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1301
    return-object v0

    .line 1284
    .end local v1    # "fields":[Ljava/lang/String;
    .end local v2    # "sdRecord":Landroid/media/SoundDoseRecord;
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :goto_71
    return-object v0
.end method

.method private static persistedStringToRecordList(Ljava/lang/String;J)Ljava/util/List;
    .registers 5
    .param p0, "records"    # Ljava/lang/String;
    .param p1, "globalTimeOffsetInSecs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Landroid/media/SoundDoseRecord;",
            ">;"
        }
    .end annotation

    .line 1272
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_30

    .line 1275
    :cond_9
    const-string v0, "\\|"

    invoke-static {p0, v0}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2}, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda2;-><init>(J)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda3;-><init>()V

    .line 1277
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 1278
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    .line 1277
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1275
    return-object v0

    .line 1273
    :goto_30
    const/4 v0, 0x0

    return-object v0
.end method

.method private static recordToPersistedString(Landroid/media/SoundDoseRecord;J)Ljava/lang/String;
    .registers 7
    .param p0, "record"    # Landroid/media/SoundDoseRecord;
    .param p1, "globalTimeOffsetInSecs"    # J

    .line 1256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Landroid/media/SoundDoseRecord;->timestamp:J

    invoke-static {v1, v2, p1, p2}, Lcom/android/server/audio/SoundDoseHelper;->convertToGlobalTime(JJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/media/SoundDoseRecord;->duration:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/media/SoundDoseRecord;->value:F

    .line 1258
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.3f"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/media/SoundDoseRecord;->averageMel:F

    .line 1259
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1256
    return-object v0
.end method

.method private static safeMediaVolumeStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 1178
    packed-switch p0, :pswitch_data_12

    .line 1184
    const/4 v0, 0x0

    return-object v0

    .line 1182
    :pswitch_5
    const-string v0, "SAFE_MEDIA_VOLUME_ACTIVE"

    return-object v0

    .line 1181
    :pswitch_8
    const-string v0, "SAFE_MEDIA_VOLUME_INACTIVE"

    return-object v0

    .line 1180
    :pswitch_b
    const-string v0, "SAFE_MEDIA_VOLUME_DISABLED"

    return-object v0

    .line 1179
    :pswitch_e
    const-string v0, "SAFE_MEDIA_VOLUME_NOT_CONFIGURED"

    return-object v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method private sanitizeDoseRecords_l()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation

    .line 1218
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x28f

    if-le v0, v1, :cond_4c

    .line 1219
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 1220
    .local v0, "nrToRemove":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Removing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " records from the total of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    .line 1221
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1220
    const-string v2, "AS.SoundDoseHelper"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1223
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1224
    .local v1, "recordIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/media/SoundDoseRecord;>;"
    :goto_3b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    if-lez v0, :cond_4c

    .line 1225
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1226
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 1227
    add-int/lit8 v0, v0, -0x1

    goto :goto_3b

    .line 1230
    .end local v0    # "nrToRemove":I
    .end local v1    # "recordIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/media/SoundDoseRecord;>;"
    :cond_4c
    return-void
.end method

.method private saveMusicActiveMs()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSafeMediaVolumeStateLock"
        }
    .end annotation

    .line 1123
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    iget v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    const/4 v2, 0x0

    const/16 v3, 0x3ec

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1124
    return-void
.end method

.method private setSafeMediaVolumeEnabled(ZLjava/lang/String;)V
    .registers 7
    .param p1, "on"    # Z
    .param p2, "caller"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSafeMediaVolumeStateLock"
        }
    .end annotation

    .line 1098
    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    if-eqz v0, :cond_2b

    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2b

    .line 1100
    const/4 v0, 0x3

    const/4 v2, 0x2

    if-eqz p1, :cond_17

    iget v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    if-ne v3, v2, :cond_17

    .line 1101
    iput v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    .line 1102
    invoke-virtual {p0, p2}, Lcom/android/server/audio/SoundDoseHelper;->enforceSafeMediaVolume(Ljava/lang/String;)V

    goto :goto_2b

    .line 1103
    :cond_17
    if-nez p1, :cond_2b

    iget v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    if-ne v3, v0, :cond_2b

    .line 1104
    iput v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    .line 1105
    iput v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    .line 1106
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    .line 1107
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->saveMusicActiveMs()V

    .line 1108
    invoke-virtual {p0}, Lcom/android/server/audio/SoundDoseHelper;->scheduleMusicActiveCheck()V

    .line 1111
    :cond_2b
    :goto_2b
    return-void
.end method

.method private updateCsdEnabled(Ljava/lang/String;)V
    .registers 11
    .param p1, "caller"    # Ljava/lang/String;

    .line 1049
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-string v1, "audio.safemedia.csd.force"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1053
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x111020e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 1055
    .local v0, "mccEnforcedSafeMedia":Z
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x111020f

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    .line 1057
    .local v1, "csdEnable":Z
    const/4 v3, 0x1

    if-eqz v0, :cond_2b

    if-nez v1, :cond_33

    :cond_2b
    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_35

    :cond_33
    move v4, v3

    goto :goto_36

    :cond_35
    move v4, v2

    .line 1059
    .local v4, "newEnabledCsd":Z
    :goto_36
    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1060
    if-nez v0, :cond_6c

    if-eqz v1, :cond_6c

    .line 1061
    :try_start_3d
    iput-boolean v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureAvailable:Z

    .line 1062
    iget-boolean v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    if-nez v6, :cond_4b

    iget-object v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-eqz v6, :cond_4c

    :cond_4b
    goto :goto_50

    :cond_4c
    move v6, v2

    goto :goto_51

    .line 1068
    :catchall_4e
    move-exception v2

    goto :goto_a5

    .line 1062
    :goto_50
    move v6, v3

    :goto_51
    move v4, v6

    .line 1063
    const-string v6, "AS.SoundDoseHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ": CSD as a feature is not enforced and enabled: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6e

    .line 1066
    :cond_6c
    iput-boolean v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureAvailable:Z

    .line 1068
    :goto_6e
    monitor-exit v5
    :try_end_6f
    .catchall {:try_start_3d .. :try_end_6f} :catchall_4e

    .line 1070
    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-nez v4, :cond_74

    move v2, v3

    :cond_74
    invoke-virtual {v5, v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_a4

    .line 1071
    const-string v2, "AS.SoundDoseHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": enabled CSD "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->initCsd()V

    .line 1074
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1075
    :try_start_99
    invoke-virtual {p0}, Lcom/android/server/audio/SoundDoseHelper;->initSafeMediaVolumeIndex()V

    .line 1076
    invoke-direct {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->updateSafeMediaVolume_l(Ljava/lang/String;)V

    .line 1077
    monitor-exit v2

    goto :goto_a4

    :catchall_a1
    move-exception v3

    monitor-exit v2
    :try_end_a3
    .catchall {:try_start_99 .. :try_end_a3} :catchall_a1

    throw v3

    .line 1079
    :cond_a4
    :goto_a4
    return-void

    .line 1068
    :goto_a5
    :try_start_a5
    monitor-exit v5
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_4e

    throw v2
.end method

.method private updateCsdForTestApi()Z
    .registers 4

    .line 400
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mForceCsdProperty:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "audio.safemedia.csd.force"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eq v0, v1, :cond_14

    .line 402
    const-string v0, "SystemPropertiesChangeCallback"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdEnabled(Ljava/lang/String;)V

    .line 405
    :cond_14
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private updateDoseAttenuation(IIIZ)V
    .registers 10
    .param p1, "newIndex"    # I
    .param p2, "device"    # I
    .param p3, "streamType"    # I
    .param p4, "isAbsoluteVolume"    # Z

    .line 894
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_9

    .line 895
    return-void

    .line 898
    :cond_9
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 899
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v1, "AS.SoundDoseHelper"

    if-nez v0, :cond_1b

    .line 900
    const-string v2, "Can not apply attenuation. ISoundDose itf is null."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 901
    return-void

    .line 905
    :cond_1b
    if-nez p4, :cond_24

    .line 907
    const/4 v2, 0x0

    :try_start_1e
    invoke-interface {v0, v2, p2}, Landroid/media/ISoundDose;->updateAttenuation(FI)V

    .line 909
    return-void

    .line 919
    :catch_22
    move-exception v2

    goto :goto_3e

    .line 912
    :cond_24
    sget-object v2, Lcom/android/server/audio/AudioService;->mStreamVolumeAlias:[I

    aget v2, v2, p3

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3d

    .line 913
    invoke-virtual {p0, p2}, Lcom/android/server/audio/SoundDoseHelper;->safeDevicesContains(I)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 914
    add-int/lit8 v2, p1, 0x5

    div-int/lit8 v2, v2, 0xa

    .line 915
    invoke-static {v3, v2, p2}, Landroid/media/AudioSystem;->getStreamVolumeDB(III)F

    move-result v2

    neg-float v2, v2

    .line 914
    invoke-interface {v0, v2, p2}, Landroid/media/ISoundDose;->updateAttenuation(FI)V
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_3d} :catch_22

    .line 922
    :cond_3d
    goto :goto_53

    .line 919
    :goto_3e
    nop

    .line 920
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not apply the attenuation for MEL calculation with volume index "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 923
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_53
    return-void
.end method

.method private updateSafeMediaVolume_l(Ljava/lang/String;)V
    .registers 14
    .param p1, "caller"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mSafeMediaVolumeStateLock"
        }
    .end annotation

    .line 1006
    nop

    .line 1007
    const-string v0, "audio.safemedia.bypass"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    nop

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1008
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    move v0, v1

    goto :goto_18

    :cond_17
    :goto_17
    move v0, v2

    :goto_18
    nop

    .line 1009
    .local v0, "safeMediaVolumeBypass":Z
    const-string v3, "audio.safemedia.force"

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 1013
    .local v3, "safeMediaVolumeForce":Z
    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x111020e

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    .line 1016
    .local v4, "mccEnforcedSafeMediaVolume":Z
    if-nez v4, :cond_30

    if-eqz v3, :cond_34

    :cond_30
    if-nez v0, :cond_34

    move v5, v2

    goto :goto_35

    :cond_34
    move v5, v1

    .line 1022
    .local v5, "safeVolumeEnabled":Z
    :goto_35
    const-wide/16 v6, 0x0

    if-eqz v5, :cond_4f

    .line 1023
    const/4 v2, 0x3

    .line 1027
    .local v2, "persistedState":I
    iget v8, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v9, 0x2

    if-eq v8, v9, :cond_53

    .line 1028
    iget v8, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    if-nez v8, :cond_4a

    .line 1029
    const/4 v8, 0x3

    iput v8, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    .line 1030
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->enforceSafeMediaVolume(Ljava/lang/String;)V

    goto :goto_53

    .line 1033
    :cond_4a
    iput v9, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    .line 1034
    iput-wide v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    goto :goto_53

    .line 1038
    .end local v2    # "persistedState":I
    :cond_4f
    const/4 v8, 0x1

    .line 1039
    .local v8, "persistedState":I
    iput v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    move v2, v8

    .line 1042
    .end local v8    # "persistedState":I
    .restart local v2    # "persistedState":I
    :cond_53
    :goto_53
    iget-object v8, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    iget-object v9, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    .line 1043
    const/16 v10, 0x3eb

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v2, v1, v11}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1042
    invoke-virtual {v8, v1, v6, v7}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1046
    return-void
.end method

.method private updateSoundDoseRecords_l([Landroid/media/SoundDoseRecord;F)V
    .registers 13
    .param p1, "newRecords"    # [Landroid/media/SoundDoseRecord;
    .param p2, "currentCsd"    # F
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCsdStateLock"
        }
    .end annotation

    .line 1189
    const-wide/16 v0, 0x0

    .line 1190
    .local v0, "totalDuration":J
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_5
    if-ge v4, v2, :cond_5a

    aget-object v5, p1, v4

    .line 1191
    .local v5, "record":Landroid/media/SoundDoseRecord;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  new record: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "AS.SoundDoseHelper"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1192
    iget v6, v5, Landroid/media/SoundDoseRecord;->duration:I

    int-to-long v8, v6

    add-long/2addr v0, v8

    .line 1194
    iget v6, v5, Landroid/media/SoundDoseRecord;->value:F

    const/4 v8, 0x0

    cmpg-float v6, v6, v8

    if-gez v6, :cond_4c

    .line 1197
    iget-object v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    new-instance v8, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda1;

    invoke-direct {v8, v5}, Lcom/android/server/audio/SoundDoseHelper$$ExternalSyntheticLambda1;-><init>(Landroid/media/SoundDoseRecord;)V

    invoke-interface {v6, v8}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    move-result v6

    if-nez v6, :cond_57

    .line 1201
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Could not find cached record to remove: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    .line 1203
    :cond_4c
    iget v6, v5, Landroid/media/SoundDoseRecord;->value:F

    cmpl-float v6, v6, v8

    if-lez v6, :cond_57

    .line 1204
    iget-object v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1190
    .end local v5    # "record":Landroid/media/SoundDoseRecord;
    :cond_57
    :goto_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 1208
    :cond_5a
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->sanitizeDoseRecords_l()V

    .line 1210
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    const/16 v5, 0x3ed

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v3, v3, v6}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 1213
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mLogger:Lcom/android/server/utils/EventLogger;

    invoke-static {p2, v0, v1}, Lcom/android/server/audio/AudioServiceEvents$SoundDoseEvent;->getDoseUpdateEvent(FJ)Lcom/android/server/audio/AudioServiceEvents$SoundDoseEvent;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 1214
    return-void
.end method


# virtual methods
.method checkSafeMediaVolume(III)Z
    .registers 6
    .param p1, "streamType"    # I
    .param p2, "index"    # I
    .param p3, "device"    # I

    .line 661
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 662
    :try_start_3
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/audio/SoundDoseHelper;->checkSafeMediaVolume_l(III)Z

    move-result v1

    .line 663
    .local v1, "result":Z
    monitor-exit v0

    .line 664
    return v1

    .line 663
    .end local v1    # "result":Z
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method configureSafeMedia(ZLjava/lang/String;)V
    .registers 11
    .param p1, "forced"    # Z
    .param p2, "caller"    # Ljava/lang/String;

    .line 755
    if-eqz p1, :cond_5

    const/16 v0, 0x3ea

    goto :goto_7

    :cond_5
    const/16 v0, 0x3e9

    .line 756
    .local v0, "msg":I
    :goto_7
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 758
    const-wide/16 v1, 0x0

    .line 759
    .local v1, "time":J
    const/4 v3, 0x0

    if-eqz p1, :cond_24

    .line 760
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-string v6, "audio.safemedia.bypass"

    invoke-static {v6, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1f

    .line 761
    move v6, v3

    goto :goto_21

    :cond_1f
    const/16 v6, 0x7530

    :goto_21
    int-to-long v6, v6

    add-long v1, v4, v6

    .line 764
    :cond_24
    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    .line 765
    invoke-virtual {v5, v0, v3, v3, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 764
    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 767
    return-void
.end method

.method disableSafeMediaVolume(Ljava/lang/String;)V
    .registers 14
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 694
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 695
    :try_start_3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 696
    .local v1, "identity":J
    const/4 v3, 0x0

    invoke-direct {p0, v3, p1}, Lcom/android/server/audio/SoundDoseHelper;->setSafeMediaVolumeEnabled(ZLjava/lang/String;)V

    .line 697
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 699
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    if-eqz v3, :cond_30

    .line 700
    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    iget v5, v3, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;->mStreamType:I

    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    iget v6, v3, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;->mIndex:I

    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    iget v7, v3, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;->mFlags:I

    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    iget v8, v3, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;->mDevice:I

    const/4 v10, 0x1

    const/4 v11, 0x1

    move-object v9, p1

    invoke-virtual/range {v4 .. v11}, Lcom/android/server/audio/AudioService;->onSetStreamVolume(IIIILjava/lang/String;ZZ)V

    .line 706
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    goto :goto_30

    .line 708
    .end local v1    # "identity":J
    :catchall_2e
    move-exception v1

    goto :goto_32

    :cond_30
    :goto_30
    monitor-exit v0

    .line 709
    return-void

    .line 708
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_2e

    throw v1
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 845
    const-string v0, "  mEnableCsd="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 846
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 847
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 848
    :try_start_19
    const-string v1, "  mCurrentCsd="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(F)V

    .line 849
    monitor-exit v0

    goto :goto_28

    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_25

    throw v1

    .line 851
    :cond_28
    :goto_28
    const-string v0, "  mSafeMediaVolumeState="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 852
    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    invoke-static {v0}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeStateToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 853
    const-string v0, "  mSafeMediaVolumeIndex="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeIndex:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 854
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_41
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_68

    .line 855
    const-string v1, "  mSafeMediaVolumeIndex["

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 856
    const-string v1, "]="

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 854
    add-int/lit8 v0, v0, 0x1

    goto :goto_41

    :cond_68
    nop

    .line 858
    .end local v0    # "i":I
    const-string v0, "  mSafeMediaVolumeDbfs="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDbfs:F

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(F)V

    .line 859
    const-string v0, "  mMusicActiveMs="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 860
    const-string v0, "  mMcc="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mMcc:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 861
    const-string v0, "  mPendingVolumeCommand="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 862
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 863
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mLogger:Lcom/android/server/utils/EventLogger;

    invoke-virtual {v0, p1}, Lcom/android/server/utils/EventLogger;->dump(Ljava/io/PrintWriter;)V

    .line 864
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 865
    return-void
.end method

.method enforceSafeMediaVolume(Ljava/lang/String;)V
    .registers 11
    .param p1, "caller"    # Ljava/lang/String;

    .line 638
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/server/audio/AudioService;->getVssVolumeForStream(I)Lcom/android/server/audio/AudioService$VolumeStreamState;

    move-result-object v0

    .line 641
    .local v0, "streamState":Lcom/android/server/audio/AudioService$VolumeStreamState;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 642
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 643
    .local v2, "deviceType":I
    invoke-virtual {v0, v2}, Lcom/android/server/audio/AudioService$VolumeStreamState;->getIndex(I)I

    move-result v3

    .line 644
    .local v3, "index":I
    invoke-virtual {p0, v2}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeIndex(I)I

    move-result v4

    .line 645
    .local v4, "safeIndex":I
    if-le v3, v4, :cond_32

    .line 646
    const/4 v5, 0x1

    invoke-virtual {v0, v4, v2, p1, v5}, Lcom/android/server/audio/AudioService$VolumeStreamState;->setIndex(IILjava/lang/String;Z)Z

    .line 648
    iget-object v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    iget-object v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioHandler:Lcom/android/server/audio/AudioService$AudioHandler;

    .line 649
    const/4 v7, 0x0

    invoke-virtual {v6, v7, v2, v7, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 648
    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 641
    .end local v2    # "deviceType":I
    .end local v3    # "index":I
    .end local v4    # "safeIndex":I
    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_35
    nop

    .line 653
    .end local v1    # "i":I
    return-void
.end method

.method enforceSafeMediaVolumeIfActive(Ljava/lang/String;)V
    .registers 5
    .param p1, "caller"    # Ljava/lang/String;

    .line 630
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 631
    :try_start_3
    iget v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_e

    .line 632
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->enforceSafeMediaVolume(Ljava/lang/String;)V

    goto :goto_e

    .line 634
    :catchall_c
    move-exception v1

    goto :goto_10

    :cond_e
    :goto_e
    monitor-exit v0

    .line 635
    return-void

    .line 634
    :goto_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_c

    throw v1
.end method

.method forceComputeCsdOnAllDevices(Z)V
    .registers 6
    .param p1, "computeCsdOnAllDevices"    # Z

    .line 502
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_f

    .line 504
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdForTestApi()Z

    move-result v0

    if-nez v0, :cond_f

    .line 505
    return-void

    .line 509
    :cond_f
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 510
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v1, "AS.SoundDoseHelper"

    if-nez v0, :cond_21

    .line 511
    const-string v2, "Sound dose interface not initialized"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 512
    return-void

    .line 516
    :cond_21
    :try_start_21
    invoke-interface {v0, p1}, Landroid/media/ISoundDose;->forceComputeCsdOnAllDevices(Z)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_24} :catch_25

    .line 519
    goto :goto_2b

    .line 517
    :catch_25
    move-exception v2

    .line 518
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Exception while forcing CSD computation on all devices"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 520
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_2b
    return-void
.end method

.method forceUseFrameworkMel(Z)V
    .registers 6
    .param p1, "useFrameworkMel"    # Z

    .line 481
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_f

    .line 483
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdForTestApi()Z

    move-result v0

    if-nez v0, :cond_f

    .line 484
    return-void

    .line 488
    :cond_f
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 489
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v1, "AS.SoundDoseHelper"

    if-nez v0, :cond_21

    .line 490
    const-string v2, "Sound dose interface not initialized"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    return-void

    .line 495
    :cond_21
    :try_start_21
    invoke-interface {v0, p1}, Landroid/media/ISoundDose;->forceUseFrameworkMel(Z)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_24} :catch_25

    .line 498
    goto :goto_2b

    .line 496
    :catch_25
    move-exception v2

    .line 497
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Exception while forcing the internal MEL computation"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 499
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_2b
    return-void
.end method

.method getCsd()F
    .registers 6

    .line 409
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    if-nez v0, :cond_11

    .line 411
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdForTestApi()Z

    move-result v0

    if-nez v0, :cond_11

    .line 412
    return v1

    .line 416
    :cond_11
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 417
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v2, "AS.SoundDoseHelper"

    if-nez v0, :cond_23

    .line 418
    const-string v3, "Sound dose interface not initialized"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    return v1

    .line 423
    :cond_23
    :try_start_23
    invoke-interface {v0}, Landroid/media/ISoundDose;->getCsd()F

    move-result v1
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_27} :catch_28

    return v1

    .line 424
    :catch_28
    move-exception v3

    .line 425
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Exception while getting the CSD value"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 426
    return v1
.end method

.method getOutputRs2UpperBound()F
    .registers 6

    .line 363
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 364
    return v1

    .line 367
    :cond_a
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 368
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v2, "AS.SoundDoseHelper"

    if-nez v0, :cond_1c

    .line 369
    const-string v3, "Sound dose interface not initialized"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    return v1

    .line 374
    :cond_1c
    :try_start_1c
    invoke-interface {v0}, Landroid/media/ISoundDose;->getOutputRs2UpperBound()F

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_20} :catch_21

    return v1

    .line 375
    :catch_21
    move-exception v3

    .line 376
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Exception while getting the RS2 exposure value"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 377
    return v1
.end method

.method getSafeMediaVolumeIndex(I)I
    .registers 4
    .param p1, "device"    # I

    .line 779
    iget v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    .line 780
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->safeDevicesContains(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 781
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeIndex(I)I

    move-result v0

    return v0

    .line 783
    :cond_10
    const/4 v0, -0x1

    return v0
.end method

.method handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 808
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_68

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected msg to handle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.SoundDoseHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_66

    .line 836
    :pswitch_20
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->onLowerVolumeToRs1()V

    .line 837
    goto :goto_66

    .line 827
    :pswitch_24
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 828
    .local v0, "device":I
    iget v3, p1, Landroid/os/Message;->arg2:I

    if-ne v3, v2, :cond_2b

    move v1, v2

    .line 829
    .local v1, "isAbsoluteVolume":Z
    :cond_2b
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/audio/AudioService$VolumeStreamState;

    .line 832
    .local v2, "streamState":Lcom/android/server/audio/AudioService$VolumeStreamState;
    invoke-virtual {v2, v0}, Lcom/android/server/audio/AudioService$VolumeStreamState;->getIndex(I)I

    move-result v3

    .line 833
    invoke-virtual {v2}, Lcom/android/server/audio/AudioService$VolumeStreamState;->getStreamType()I

    move-result v4

    .line 832
    invoke-direct {p0, v3, v0, v4, v1}, Lcom/android/server/audio/SoundDoseHelper;->updateDoseAttenuation(IIIZ)V

    .line 834
    goto :goto_66

    .line 824
    .end local v0    # "device":I
    .end local v1    # "isAbsoluteVolume":Z
    .end local v2    # "streamState":Lcom/android/server/audio/AudioService$VolumeStreamState;
    :pswitch_3b
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->onPersistSoundDoseRecords()V

    .line 825
    goto :goto_66

    .line 818
    :pswitch_3f
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 819
    .local v0, "musicActiveMs":I
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "unsafe_volume_music_active_ms"

    const/4 v4, -0x2

    invoke-virtual {v1, v2, v3, v0, v4}, Lcom/android/server/audio/SettingsAdapter;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 822
    goto :goto_66

    .line 815
    .end local v0    # "musicActiveMs":I
    :pswitch_51
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/android/server/audio/SoundDoseHelper;->onPersistSafeVolumeState(I)V

    .line 816
    goto :goto_66

    .line 811
    :pswitch_57
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v3, 0x3ea

    if-ne v0, v3, :cond_5e

    move v1, v2

    :cond_5e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/android/server/audio/SoundDoseHelper;->onConfigureSafeMedia(ZLjava/lang/String;)V

    .line 813
    nop

    .line 842
    :goto_66
    return-void

    nop

    :pswitch_data_68
    .packed-switch 0x3e9
        :pswitch_57
        :pswitch_57
        :pswitch_51
        :pswitch_3f
        :pswitch_3b
        :pswitch_24
        :pswitch_20
    .end packed-switch
.end method

.method initCachedAudioDeviceCategories(Ljava/util/Collection;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/android/server/audio/AdiDeviceState;",
            ">;)V"
        }
    .end annotation

    .line 597
    .local p1, "deviceStates":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/android/server/audio/AdiDeviceState;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/audio/AdiDeviceState;

    .line 598
    .local v1, "state":Lcom/android/server/audio/AdiDeviceState;
    invoke-virtual {v1}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v2

    if-eqz v2, :cond_39

    .line 599
    new-instance v2, Landroid/media/ISoundDose$AudioDeviceCategory;

    invoke-direct {v2}, Landroid/media/ISoundDose$AudioDeviceCategory;-><init>()V

    .line 601
    .local v2, "audioDeviceCategory":Landroid/media/ISoundDose$AudioDeviceCategory;
    invoke-virtual {v1}, Lcom/android/server/audio/AdiDeviceState;->getDeviceAddress()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->address:Ljava/lang/String;

    .line 602
    invoke-virtual {v1}, Lcom/android/server/audio/AdiDeviceState;->getInternalDeviceType()I

    move-result v3

    iput v3, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->internalAudioType:I

    .line 603
    nop

    .line 604
    invoke-virtual {v1}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_31

    const/4 v3, 0x1

    goto :goto_32

    :cond_31
    const/4 v3, 0x0

    :goto_32
    iput-boolean v3, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->csdCompatible:Z

    .line 605
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mCachedAudioDeviceCategories:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 607
    .end local v1    # "state":Lcom/android/server/audio/AdiDeviceState;
    .end local v2    # "audioDeviceCategory":Landroid/media/ISoundDose$AudioDeviceCategory;
    :cond_39
    goto :goto_4

    .line 608
    :cond_3a
    return-void
.end method

.method initSafeMediaVolumeIndex()V
    .registers 5

    .line 770
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_24

    .line 771
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    .line 772
    .local v1, "deviceType":I
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_21

    .line 773
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-direct {p0, v1}, Lcom/android/server/audio/SoundDoseHelper;->getSafeDeviceMediaVolumeIndex(I)I

    move-result v3

    invoke-virtual {v2, v1, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 770
    .end local v1    # "deviceType":I
    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    nop

    .line 776
    .end local v0    # "i":I
    return-void
.end method

.method initSafeVolumes()V
    .registers 4

    .line 346
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 348
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 350
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 352
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 354
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const v1, 0x20000002

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 356
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/16 v1, 0x100

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 358
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/16 v1, 0x80

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 360
    return-void
.end method

.method invalidatePendingVolumeCommand()V
    .registers 3

    .line 802
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 803
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    .line 804
    monitor-exit v0

    .line 805
    return-void

    .line 804
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method isCsdAsAFeatureAvailable()Z
    .registers 3

    .line 542
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 543
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureAvailable:Z

    monitor-exit v0

    return v1

    .line 544
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method isCsdAsAFeatureEnabled()Z
    .registers 3

    .line 548
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 549
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    monitor-exit v0

    return v1

    .line 550
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method isCsdEnabled()Z
    .registers 6

    .line 523
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 524
    return v1

    .line 527
    :cond_a
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 528
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v2, "AS.SoundDoseHelper"

    if-nez v0, :cond_1c

    .line 529
    const-string v3, "Sound dose interface not initialized"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    return v1

    .line 534
    :cond_1c
    :try_start_1c
    invoke-interface {v0}, Landroid/media/ISoundDose;->isSoundDoseHalSupported()Z

    move-result v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_20} :catch_21

    return v1

    .line 535
    :catch_21
    move-exception v3

    .line 536
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "Exception while querying the csd enabled status"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 538
    .end local v3    # "e":Landroid/os/RemoteException;
    return v1
.end method

.method onCheckMusicActive(Ljava/lang/String;Z)V
    .registers 13
    .param p1, "caller"    # Ljava/lang/String;
    .param p2, "isStreamActive"    # Z

    .line 725
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 726
    :try_start_3
    iget v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_71

    .line 727
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/android/server/audio/AudioService;->getDeviceForStream(I)I

    move-result v1

    .line 728
    .local v1, "device":I
    invoke-virtual {p0, v1}, Lcom/android/server/audio/SoundDoseHelper;->safeDevicesContains(I)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_6c

    if-eqz p2, :cond_6c

    .line 729
    invoke-virtual {p0}, Lcom/android/server/audio/SoundDoseHelper;->scheduleMusicActiveCheck()V

    .line 730
    iget-object v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v3, v2, v1}, Lcom/android/server/audio/AudioService;->getVssVolumeForDevice(II)I

    move-result v2

    .line 732
    .local v2, "index":I
    invoke-virtual {p0, v1}, Lcom/android/server/audio/SoundDoseHelper;->safeMediaVolumeIndex(I)I

    move-result v3

    if-le v2, v3, :cond_6b

    .line 734
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 735
    .local v6, "curTimeMs":J
    iget-wide v8, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    cmp-long v3, v8, v4

    if-eqz v3, :cond_3f

    .line 736
    iget v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    iget-wide v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    sub-long v4, v6, v4

    long-to-int v4, v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    goto :goto_3f

    .line 751
    .end local v1    # "device":I
    .end local v2    # "index":I
    .end local v6    # "curTimeMs":J
    :catchall_3d
    move-exception v1

    goto :goto_73

    .line 738
    .restart local v1    # "device":I
    .restart local v2    # "index":I
    .restart local v6    # "curTimeMs":J
    :cond_3f
    :goto_3f
    iput-wide v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    .line 739
    const-string v3, "AS.SoundDoseHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onCheckMusicActive() mMusicActiveMs: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    iget v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    const v4, 0x44aa200

    if-le v3, v4, :cond_68

    .line 741
    const/4 v3, 0x1

    invoke-direct {p0, v3, p1}, Lcom/android/server/audio/SoundDoseHelper;->setSafeMediaVolumeEnabled(ZLjava/lang/String;)V

    .line 742
    const/4 v3, 0x0

    iput v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    .line 744
    :cond_68
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->saveMusicActiveMs()V

    .line 746
    .end local v2    # "index":I
    .end local v6    # "curTimeMs":J
    :cond_6b
    goto :goto_71

    .line 747
    :cond_6c
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->cancelMusicActiveCheck()V

    .line 748
    iput-wide v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMusicActiveTimeMs:J

    .line 751
    .end local v1    # "device":I
    :cond_71
    :goto_71
    monitor-exit v0

    .line 752
    return-void

    .line 751
    :goto_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_3 .. :try_end_74} :catchall_3d

    throw v1
.end method

.method raiseVolumeDisplaySafeMediaVolume(IIII)Z
    .registers 6
    .param p1, "streamType"    # I
    .param p2, "index"    # I
    .param p3, "device"    # I
    .param p4, "flags"    # I

    .line 789
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/audio/SoundDoseHelper;->checkSafeMediaVolume(III)Z

    move-result v0

    if-nez v0, :cond_8

    .line 790
    const/4 v0, 0x0

    return v0

    .line 793
    :cond_8
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mVolumeController:Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;

    invoke-interface {v0, p4}, Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;->postDisplaySafeVolumeWarning(I)V

    .line 794
    const/4 v0, 0x1

    return v0
.end method

.method reset(Z)V
    .registers 7
    .param p1, "resetISoundDose"    # Z

    .line 868
    const-string v0, "AS.SoundDoseHelper"

    const-string v1, "Reset the sound dose helper"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    if-eqz p1, :cond_14

    .line 871
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDoseCallback:Landroid/media/ISoundDoseCallback$Stub;

    invoke-static {v1}, Landroid/media/AudioSystem;->getSoundDoseInterface(Landroid/media/ISoundDoseCallback;)Landroid/media/ISoundDose;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 874
    :cond_14
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 876
    :try_start_17
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/ISoundDose;

    .line 877
    .local v1, "soundDose":Landroid/media/ISoundDose;
    if-eqz v1, :cond_5f

    invoke-interface {v1}, Landroid/media/ISoundDose;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-eqz v2, :cond_5f

    .line 878
    iget v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_5f

    .line 879
    const-string v2, "AS.SoundDoseHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Resetting the saved sound dose value "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    const/4 v3, 0x0

    new-array v3, v3, [Landroid/media/SoundDoseRecord;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/media/SoundDoseRecord;

    .line 883
    .local v2, "records":[Landroid/media/SoundDoseRecord;
    iget v3, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    invoke-interface {v1, v3, v2}, Landroid/media/ISoundDose;->resetCsd(F[Landroid/media/SoundDoseRecord;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_5a} :catch_5d
    .catchall {:try_start_17 .. :try_end_5a} :catchall_5b

    goto :goto_5f

    .line 889
    .end local v1    # "soundDose":Landroid/media/ISoundDose;
    .end local v2    # "records":[Landroid/media/SoundDoseRecord;
    :catchall_5b
    move-exception v1

    goto :goto_62

    .line 886
    :catch_5d
    move-exception v1

    goto :goto_60

    .line 888
    :cond_5f
    :goto_5f
    nop

    .line 889
    :goto_60
    :try_start_60
    monitor-exit v0

    .line 890
    return-void

    .line 889
    :goto_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_5b

    throw v1
.end method

.method resetCsdTimeouts()V
    .registers 4

    .line 468
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_f

    .line 470
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdForTestApi()Z

    move-result v0

    if-nez v0, :cond_f

    .line 471
    return-void

    .line 475
    :cond_f
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 476
    const-wide/16 v1, -0x1

    :try_start_14
    iput-wide v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mLastMomentaryExposureTimeMs:J

    .line 477
    monitor-exit v0

    .line 478
    return-void

    .line 477
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method restoreMusicActiveMs()V
    .registers 7

    .line 620
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 621
    :try_start_3
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 622
    invoke-virtual {v2}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string/jumbo v3, "unsafe_volume_music_active_ms"

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v5, v4}, Lcom/android/server/audio/SettingsAdapter;->getSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    .line 621
    const v2, 0x44aa200

    invoke-static {v1, v5, v2}, Landroid/util/MathUtils;->constrain(III)I

    move-result v1

    iput v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveMs:I

    .line 626
    monitor-exit v0

    .line 627
    return-void

    .line 626
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method safeDevicesContains(I)Z
    .registers 4
    .param p1, "device"    # I

    .line 798
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-ltz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method safeMediaVolumeIndex(I)I
    .registers 5
    .param p1, "device"    # I

    .line 611
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeDevices:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 612
    .local v0, "vol":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_f

    .line 613
    sget-object v1, Lcom/android/server/audio/AudioService;->MAX_STREAM_VOLUME:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    return v1

    .line 616
    :cond_f
    return v0
.end method

.method scheduleMusicActiveCheck()V
    .registers 7

    .line 712
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 713
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->cancelMusicActiveCheck()V

    .line 714
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.server.audio.action.CHECK_MUSIC_ACTIVE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0xc000000

    const/4 v4, 0x1

    invoke-static {v1, v4, v2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    .line 718
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mAlarmManager:Landroid/app/AlarmManager;

    .line 719
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    add-long/2addr v2, v4

    iget-object v4, p0, Lcom/android/server/audio/SoundDoseHelper;->mMusicActiveIntent:Landroid/app/PendingIntent;

    .line 718
    const/4 v5, 0x2

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 721
    monitor-exit v0

    .line 722
    return-void

    .line 721
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method setAudioDeviceCategory(Ljava/lang/String;IZ)V
    .registers 8
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "internalAudioType"    # I
    .param p3, "isHeadphone"    # Z

    .line 574
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_9

    .line 575
    return-void

    .line 578
    :cond_9
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 579
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v1, "AS.SoundDoseHelper"

    if-nez v0, :cond_1b

    .line 580
    const-string v2, "Sound dose interface not initialized"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    return-void

    .line 585
    :cond_1b
    :try_start_1b
    new-instance v2, Landroid/media/ISoundDose$AudioDeviceCategory;

    invoke-direct {v2}, Landroid/media/ISoundDose$AudioDeviceCategory;-><init>()V

    .line 587
    .local v2, "audioDeviceCategory":Landroid/media/ISoundDose$AudioDeviceCategory;
    iput-object p1, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->address:Ljava/lang/String;

    .line 588
    iput p2, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->internalAudioType:I

    .line 589
    iput-boolean p3, v2, Landroid/media/ISoundDose$AudioDeviceCategory;->csdCompatible:Z

    .line 590
    invoke-interface {v0, v2}, Landroid/media/ISoundDose;->setAudioDeviceCategory(Landroid/media/ISoundDose$AudioDeviceCategory;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_29} :catch_2a

    .line 593
    .end local v2    # "audioDeviceCategory":Landroid/media/ISoundDose$AudioDeviceCategory;
    goto :goto_30

    .line 591
    :catch_2a
    move-exception v2

    .line 592
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Exception while setting the audio device category"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 594
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_30
    return-void
.end method

.method setCsd(F)V
    .registers 8
    .param p1, "csd"    # F

    .line 431
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_f

    .line 433
    invoke-direct {p0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdForTestApi()Z

    move-result v0

    if-nez v0, :cond_f

    .line 434
    return-void

    .line 439
    :cond_f
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 440
    :try_start_12
    iput p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    .line 441
    float-to-double v1, p1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mNextCsdWarning:F

    .line 443
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 445
    iget v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mCurrentCsd:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_43

    .line 446
    new-instance v1, Landroid/media/SoundDoseRecord;

    invoke-direct {v1}, Landroid/media/SoundDoseRecord;-><init>()V

    .line 447
    .local v1, "record":Landroid/media/SoundDoseRecord;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iput-wide v2, v1, Landroid/media/SoundDoseRecord;->timestamp:J

    .line 448
    iput p1, v1, Landroid/media/SoundDoseRecord;->value:F

    .line 449
    iget-object v2, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 452
    .end local v1    # "record":Landroid/media/SoundDoseRecord;
    :catchall_41
    move-exception v1

    goto :goto_6e

    .line 451
    :cond_43
    :goto_43
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mDoseRecords:Ljava/util/List;

    const/4 v2, 0x0

    new-array v2, v2, [Landroid/media/SoundDoseRecord;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/media/SoundDoseRecord;

    .line 452
    .local v1, "doseRecordsArray":[Landroid/media/SoundDoseRecord;
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_12 .. :try_end_4f} :catchall_41

    .line 454
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 455
    .local v0, "soundDose":Landroid/media/ISoundDose;
    if-nez v0, :cond_61

    .line 456
    const-string v2, "AS.SoundDoseHelper"

    const-string v3, "Sound dose interface not initialized"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    return-void

    .line 461
    :cond_61
    :try_start_61
    invoke-interface {v0, p1, v1}, Landroid/media/ISoundDose;->resetCsd(F[Landroid/media/SoundDoseRecord;)V
    :try_end_64
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_64} :catch_65

    .line 464
    goto :goto_6d

    .line 462
    :catch_65
    move-exception v2

    .line 463
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "AS.SoundDoseHelper"

    const-string v4, "Exception while setting the CSD value"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 465
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_6d
    return-void

    .line 452
    .end local v0    # "soundDose":Landroid/media/ISoundDose;
    .end local v1    # "doseRecordsArray":[Landroid/media/SoundDoseRecord;
    :goto_6e
    :try_start_6e
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_41

    throw v1
.end method

.method setCsdAsAFeatureEnabled(Z)V
    .registers 12
    .param p1, "csdAsAFeatureEnabled"    # Z

    .line 555
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mCsdAsAFeatureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 556
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, p1, :cond_11

    iget-boolean v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureAvailable:Z

    if-eqz v1, :cond_11

    move v1, v3

    goto :goto_12

    .line 566
    :catchall_f
    move-exception v1

    goto :goto_40

    .line 556
    :cond_11
    move v1, v2

    :goto_12
    nop

    .line 557
    .local v1, "doUpdate":Z
    iput-boolean p1, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    .line 558
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_f

    .line 560
    .local v4, "callingIdentity":J
    :try_start_19
    iget-object v6, p0, Lcom/android/server/audio/SoundDoseHelper;->mSettings:Lcom/android/server/audio/SettingsAdapter;

    iget-object v7, p0, Lcom/android/server/audio/SoundDoseHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v7}, Lcom/android/server/audio/AudioService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "audio_safe_csd_as_a_feature_enabled"

    .line 562
    iget-boolean v9, p0, Lcom/android/server/audio/SoundDoseHelper;->mIsCsdAsAFeatureEnabled:Z

    if-eqz v9, :cond_28

    move v2, v3

    .line 560
    :cond_28
    const/4 v3, -0x2

    invoke-virtual {v6, v7, v8, v2, v3}, Lcom/android/server/audio/SettingsAdapter;->putSecureIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z
    :try_end_2c
    .catchall {:try_start_19 .. :try_end_2c} :catchall_3a

    .line 564
    :try_start_2c
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 565
    nop

    .line 566
    .end local v4    # "callingIdentity":J
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_f

    .line 568
    if-eqz v1, :cond_39

    .line 569
    const-string/jumbo v0, "setCsdAsAFeatureEnabled"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SoundDoseHelper;->updateCsdEnabled(Ljava/lang/String;)V

    .line 571
    :cond_39
    return-void

    .line 564
    .restart local v4    # "callingIdentity":J
    :catchall_3a
    move-exception v2

    :try_start_3b
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 565
    nop

    .end local p0    # "this":Lcom/android/server/audio/SoundDoseHelper;
    .end local p1    # "csdAsAFeatureEnabled":Z
    throw v2

    .line 566
    .end local v1    # "doUpdate":Z
    .end local v4    # "callingIdentity":J
    .restart local p0    # "this":Lcom/android/server/audio/SoundDoseHelper;
    .restart local p1    # "csdAsAFeatureEnabled":Z
    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_f

    throw v1
.end method

.method setOutputRs2UpperBound(F)V
    .registers 6
    .param p1, "rs2Value"    # F

    .line 382
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mEnableCsd:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_9

    .line 383
    return-void

    .line 386
    :cond_9
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSoundDose:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/ISoundDose;

    .line 387
    .local v0, "soundDose":Landroid/media/ISoundDose;
    const-string v1, "AS.SoundDoseHelper"

    if-nez v0, :cond_1b

    .line 388
    const-string v2, "Sound dose interface not initialized"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    return-void

    .line 393
    :cond_1b
    :try_start_1b
    invoke-interface {v0, p1}, Landroid/media/ISoundDose;->setOutputRs2UpperBound(F)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1e} :catch_1f

    .line 396
    goto :goto_25

    .line 394
    :catch_1f
    move-exception v2

    .line 395
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Exception while setting the RS2 exposure value"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 397
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_25
    return-void
.end method

.method willDisplayWarningAfterCheckVolume(IIII)Z
    .registers 7
    .param p1, "streamType"    # I
    .param p2, "index"    # I
    .param p3, "device"    # I
    .param p4, "flags"    # I

    .line 682
    iget-object v0, p0, Lcom/android/server/audio/SoundDoseHelper;->mSafeMediaVolumeStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 683
    :try_start_3
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/audio/SoundDoseHelper;->checkSafeMediaVolume_l(III)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 684
    iget-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mVolumeController:Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;

    invoke-interface {v1, p4}, Lcom/android/server/audio/AudioService$ISafeHearingVolumeController;->postDisplaySafeVolumeWarning(I)V

    .line 685
    new-instance v1, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    invoke-direct {v1, p1, p2, p4, p3}, Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;-><init>(IIII)V

    iput-object v1, p0, Lcom/android/server/audio/SoundDoseHelper;->mPendingVolumeCommand:Lcom/android/server/audio/SoundDoseHelper$StreamVolumeCommand;

    .line 687
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 689
    :catchall_18
    move-exception v1

    goto :goto_1d

    :cond_1a
    monitor-exit v0

    .line 690
    const/4 v0, 0x0

    return v0

    .line 689
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_18

    throw v1
.end method
