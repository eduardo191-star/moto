.class public Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;
.super Ljava/lang/Object;
.source "SoundChangeListenerSingleton.java"


# static fields
.field static final LOG_TAG:Ljava/lang/String; = "SoundChangeListenerSingleton"


# instance fields
.field private final ACTION_SPEAKERPHONE_STATE_CHANGED:Ljava/lang/String;

.field private final STREAM_DEVICES_CHANGED_ACTION:Ljava/lang/String;

.field private final VOLUME_CHANGED_ACTION:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private mSettingsChangeObserver:Landroid/database/ContentObserver;

.field private final mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

.field private mVolumeChangeReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$monSettingsChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Landroid/net/Uri;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->onSettingsChanged(Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monVolumeStreamsChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->onVolumeStreamsChanged()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;)V
    .registers 5

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->VOLUME_CHANGED_ACTION:Ljava/lang/String;

    .line 28
    const-string v0, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->STREAM_DEVICES_CHANGED_ACTION:Ljava/lang/String;

    .line 30
    const-string v0, "android.media.action.SPEAKERPHONE_STATE_CHANGED"

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->ACTION_SPEAKERPHONE_STATE_CHANGED:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 44
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    return-void
.end method

.method private createBroadcastReceiver()Landroid/content/BroadcastReceiver;
    .registers 2

    .line 123
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$2;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$2;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V

    return-object v0
.end method

.method private createSettingsChangeObserver()Landroid/database/ContentObserver;
    .registers 3

    .line 104
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$1;-><init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Landroid/os/Handler;)V

    return-object v0
.end method

.method private onSettingsChanged(Landroid/net/Uri;)V
    .registers 4

    .line 65
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;)V

    .line 68
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->onSettingsChanged(Landroid/net/Uri;)V

    return-void
.end method

.method private onVolumeStreamsChanged()V
    .registers 3

    .line 72
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSoundSettings:Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;)V

    .line 75
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundChangedInteractor;->onVolumeStreamChanged()V

    return-void
.end method


# virtual methods
.method public listenToAllSettings()V
    .registers 6

    .line 79
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->createSettingsChangeObserver()Landroid/database/ContentObserver;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    .line 80
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->globalSettings:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 81
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v3, v1, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_10

    .line 87
    :cond_29
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->secureSettings:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_33
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 88
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v3, v1, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_33

    .line 94
    :cond_4b
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/gateways/SoundSettingsAndVolumeStreams;->systemSettings:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_55
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    .line 95
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v3, v1, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_55

    :cond_6d
    return-void
.end method

.method public listenToAllVolumesStreams()V
    .registers 4

    .line 114
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->createBroadcastReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mVolumeChangeReceiver:Landroid/content/BroadcastReceiver;

    .line 115
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 116
    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 117
    const-string v1, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 118
    const-string v1, "android.media.action.SPEAKERPHONE_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mVolumeChangeReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method public registerToAll()V
    .registers 1

    .line 48
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->listenToAllSettings()V

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->listenToAllVolumesStreams()V

    return-void
.end method

.method public unregisterFromAll()V
    .registers 4

    .line 53
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_f

    .line 54
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    :cond_f
    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mSettingsChangeObserver:Landroid/database/ContentObserver;

    .line 58
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mVolumeChangeReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_1b

    .line 59
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 61
    :cond_1b
    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->mVolumeChangeReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method
