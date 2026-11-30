.class public Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;
.super Ljava/lang/Object;
.source "SettingsAccessControlPolicy.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "SettingsAccessControlPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mQsTilesObserver:Landroid/database/ContentObserver;

.field private final mSafetyCenterObserver:Landroid/database/ContentObserver;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method static bridge synthetic -$$Nest$mhideQSTiles(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->hideQSTiles()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideSafetyCenter(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->hideSafetyCenter()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 47
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 49
    new-instance p2, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$1;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mQsTilesObserver:Landroid/database/ContentObserver;

    .line 57
    new-instance p2, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$2;

    invoke-direct {p2, p0, v0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy$2;-><init>(Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mSafetyCenterObserver:Landroid/database/ContentObserver;

    .line 65
    iget-boolean p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    if-eqz p1, :cond_23

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->enforce()V

    :cond_23
    return-void
.end method

.method private enforce()V
    .registers 3

    .line 85
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->observeQsTiles()V

    .line 87
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->hideQSTiles()V

    .line 88
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->observeSafetyCenter()V

    .line 89
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->hideSafetyCenter()V

    .line 90
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private hideQSTiles()V
    .registers 7

    .line 111
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 112
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 114
    const-string v1, "sysui_qs_tiles"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 115
    sget-boolean v3, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v3, :cond_2e

    sget-object v3, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "hideQSTiles, current tiles: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :cond_2e
    const-string v3, "flashlight"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 117
    invoke-static {p0, v1, v3, v0}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    :cond_39
    return-void
.end method

.method private hideSafetyCenter()V
    .registers 4

    .line 140
    const-string p0, "privacy/safety_center_is_enabled"

    .line 141
    invoke-static {p0}, Landroid/provider/Settings$Config;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 142
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_20

    sget-object v0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hideSafetyCenter, safety_center_is_enabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    :cond_20
    const-string p0, "privacy"

    const-string v0, "safety_center_is_enabled"

    const-string v1, "false"

    const/4 v2, 0x1

    invoke-static {p0, v0, v1, v2}, Landroid/provider/Settings$Config;->putString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method

.method private observeQsTiles()V
    .registers 4

    .line 102
    const-string v0, "sysui_qs_tiles"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 103
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mQsTilesObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private observeSafetyCenter()V
    .registers 4

    .line 125
    sget-object v0, Landroid/provider/Settings$Config;->CONTENT_URI:Landroid/net/Uri;

    const-string v1, "privacy"

    .line 127
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "safety_center_is_enabled"

    .line 126
    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mSafetyCenterObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private release()V
    .registers 3

    .line 94
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 95
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->removeQsTilesObserver()V

    .line 96
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->removeSafetyCenterObserver()V

    .line 97
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private removeQsTilesObserver()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mQsTilesObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private removeSafetyCenterObserver()V
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mSafetyCenterObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method private sendSettingsAccessRestrictionChangeBroadcast()V
    .registers 6

    .line 157
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 158
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 159
    const-string v3, "com.motorola.enterprise.SETTINGS_ACCESS_RESTRICTION_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x1000000

    .line 160
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 161
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    const-string v4, "com.motorola.enterprise.permission.MOTO_DEVICE_POLICY_CHANGED"

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 162
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 163
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public disallowDeviceSettingsChange(Z)V
    .registers 5

    .line 69
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    if-ne v0, p1, :cond_e

    .line 70
    sget-object p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "disallowDeviceSettingsChange new value is equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_e
    if-eqz p1, :cond_14

    .line 74
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->enforce()V

    goto :goto_17

    .line 75
    :cond_14
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->release()V

    .line 77
    :goto_17
    sget-object v0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disallowDeviceSettingsChange -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    .line 79
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 81
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->sendSettingsAccessRestrictionChangeBroadcast()V

    return-void
.end method

.method public hasRestrictionForIntent(Landroid/content/Intent;)Z
    .registers 2

    .line 171
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->isDeviceSettingsChangeDisabled()Z

    move-result p0

    if-eqz p0, :cond_13

    new-instance p0, Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;

    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;-><init>()V

    .line 172
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/settingsaccesscontrol/RestrictedIntentsMapper;->isIntentRestricted(Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method public isDeviceSettingsChangeDisabled()Z
    .registers 4

    .line 151
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceSettingsChangeState:Z

    .line 152
    sget-object v0, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDeviceSettingsChangeDisabled: value -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public reset()V
    .registers 1

    .line 167
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->release()V

    return-void
.end method
