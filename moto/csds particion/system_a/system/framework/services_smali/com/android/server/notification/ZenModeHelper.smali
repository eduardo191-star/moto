.class public Lcom/android/server/notification/ZenModeHelper;
.super Ljava/lang/Object;
.source "ZenModeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;,
        Lcom/android/server/notification/ZenModeHelper$Metrics;,
        Lcom/android/server/notification/ZenModeHelper$H;,
        Lcom/android/server/notification/ZenModeHelper$Callback;,
        Lcom/android/server/notification/ZenModeHelper$SettingsObserver;
    }
.end annotation


# static fields
.field static final DEBUG:Z

.field private static final DELETED_RULE_KEPT_FOR:Ljava/time/Duration;

.field private static final IMPLICIT_RULE_ID_PREFIX:Ljava/lang/String; = "implicit_"

.field private static final MAX_ICON_RESOURCE_NAME_LENGTH:I = 0x3e8

.field private static final PACKAGE_ANDROID:Ljava/lang/String; = "android"

.field private static final RULE_INSTANCE_GRACE_PERIOD:I = 0xf731400

.field static final RULE_LIMIT_PER_PACKAGE:I = 0x64

.field static final SEND_ACTIVATION_AZR_STATUSES:J = 0x1265fc51L

.field public static final SUPPRESSED_EFFECT_ALL:J = 0x3L

.field public static final SUPPRESSED_EFFECT_CALLS:J = 0x2L

.field public static final SUPPRESSED_EFFECT_NOTIFICATIONS:J = 0x1L

.field static final TAG:Ljava/lang/String; = "ZenModeHelper"


# instance fields
.field private final mAppOps:Landroid/app/AppOpsManager;

.field protected mAudioManager:Landroid/media/AudioManagerInternal;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mCallbacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/notification/ZenModeHelper$Callback;",
            ">;"
        }
    .end annotation
.end field

.field private final mClock:Ljava/time/Clock;

.field protected final mConditions:Lcom/android/server/notification/ZenModeConditions;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field protected mConfig:Landroid/service/notification/ZenModeConfig;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mConfigLock:Ljava/lang/Object;

.field final mConfigs:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigsArrayLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/service/notification/ZenModeConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final mConfigsArrayLock:Ljava/lang/Object;

.field private mConsolidatedDeviceEffects:Landroid/service/notification/ZenDeviceEffects;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation
.end field

.field protected mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mDefaultConfig:Landroid/service/notification/ZenModeConfig;

.field private mDeviceEffectsApplier:Landroid/service/notification/DeviceEffectsApplier;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation
.end field

.field private final mFiltering:Lcom/android/server/notification/ZenModeFiltering;

.field private final mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

.field private final mHandler:Lcom/android/server/notification/ZenModeHelper$H;

.field protected mIsSystemServicesReady:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mMetrics:Lcom/android/server/notification/ZenModeHelper$Metrics;

.field private final mNotificationManager:Landroid/app/NotificationManager;

.field protected mPm:Landroid/content/pm/PackageManager;

.field private mPriorityOnlyDndExemptPackages:[Ljava/lang/String;

.field private final mRingerModeDelegate:Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;

.field protected final mRulesUidCache:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mServiceConfig:Lcom/android/server/notification/ManagedServices$Config;

.field private final mSettingsObserver:Lcom/android/server/notification/ZenModeHelper$SettingsObserver;

.field private mSuppressedEffects:J

.field private mUser:I

.field protected mZenMode:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mZenModeEventLogger:Lcom/android/server/notification/ZenModeEventLogger;


# direct methods
.method public static synthetic $r8$lambda$eRrwxkgWpfihdPxrY4DPv0eGIlU(Lcom/android/server/notification/ZenModeHelper;Ljava/lang/String;Landroid/service/notification/ZenModeConfig$ZenRule;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/ZenModeHelper;->lambda$newImplicitZenRule$0(Ljava/lang/String;Landroid/service/notification/ZenModeConfig$ZenRule;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmConfigLock(Lcom/android/server/notification/ZenModeHelper;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/notification/ZenModeHelper;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/notification/ZenModeHelper;)Lcom/android/server/notification/ZenModeHelper$H;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMetrics(Lcom/android/server/notification/ZenModeHelper;)Lcom/android/server/notification/ZenModeHelper$Metrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/ZenModeHelper;->mMetrics:Lcom/android/server/notification/ZenModeHelper$Metrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mapplyConsolidatedDeviceEffects(Lcom/android/server/notification/ZenModeHelper;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->applyConsolidatedDeviceEffects(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchOnZenModeChanged(Lcom/android/server/notification/ZenModeHelper;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnZenModeChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetZenModeSetting(Lcom/android/server/notification/ZenModeHelper;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->getZenModeSetting()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msetManualZenMode(Lcom/android/server/notification/ZenModeHelper;ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/notification/ZenModeHelper;->setManualZenMode(ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPreviousRingerModeSetting(Lcom/android/server/notification/ZenModeHelper;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->setPreviousRingerModeSetting(Ljava/lang/Integer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateRingerAndAudio(Lcom/android/server/notification/ZenModeHelper;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->updateRingerAndAudio(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 146
    const-string v0, "ZenModeHelper"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    .line 153
    const-wide/16 v0, 0x1e

    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/server/notification/ZenModeHelper;->DELETED_RULE_KEPT_FOR:Ljava/time/Duration;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Ljava/time/Clock;Lcom/android/server/notification/ConditionProviders;Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;Lcom/android/server/notification/ZenModeEventLogger;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "clock"    # Ljava/time/Clock;
    .param p4, "conditionProviders"    # Lcom/android/server/notification/ConditionProviders;
    .param p5, "flagResolver"    # Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;
    .param p6, "zenModeEventLogger"    # Lcom/android/server/notification/ZenModeEventLogger;

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mRulesUidCache:Landroid/util/ArrayMap;

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    .line 178
    new-instance v0, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;

    invoke-direct {v0, p0}, Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;-><init>(Lcom/android/server/notification/ZenModeHelper;)V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mRingerModeDelegate:Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;

    .line 181
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    .line 182
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    .line 184
    new-instance v0, Lcom/android/server/notification/ZenModeHelper$Metrics;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/notification/ZenModeHelper$Metrics;-><init>(Lcom/android/server/notification/ZenModeHelper;Lcom/android/server/notification/ZenModeHelper$Metrics-IA;)V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mMetrics:Lcom/android/server/notification/ZenModeHelper$Metrics;

    .line 191
    new-instance v0, Landroid/service/notification/ZenDeviceEffects$Builder;

    invoke-direct {v0}, Landroid/service/notification/ZenDeviceEffects$Builder;-><init>()V

    .line 192
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects$Builder;->build()Landroid/service/notification/ZenDeviceEffects;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 193
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/notification/ZenModeHelper;->mUser:I

    .line 195
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    .line 217
    iput-object p1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 218
    new-instance v2, Lcom/android/server/notification/ZenModeHelper$H;

    invoke-direct {v2, p0, p2, v1}, Lcom/android/server/notification/ZenModeHelper$H;-><init>(Lcom/android/server/notification/ZenModeHelper;Landroid/os/Looper;Lcom/android/server/notification/ZenModeHelper$H-IA;)V

    iput-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    .line 219
    iput-object p3, p0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    .line 220
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mMetrics:Lcom/android/server/notification/ZenModeHelper$Metrics;

    invoke-virtual {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->addCallback(Lcom/android/server/notification/ZenModeHelper$Callback;)V

    .line 221
    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    iput-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mAppOps:Landroid/app/AppOpsManager;

    .line 222
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mNotificationManager:Landroid/app/NotificationManager;

    .line 224
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 225
    invoke-static {}, Landroid/service/notification/ZenModeConfig;->getDefaultConfig()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    goto :goto_7c

    .line 226
    :cond_72
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->readDefaultConfig(Landroid/content/res/Resources;)Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    :goto_7c
    iput-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    .line 227
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->updateDefaultConfigAutomaticRules()V

    .line 228
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v1

    if-eqz v1, :cond_8a

    .line 229
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->updateDefaultAutomaticRulePolicies()V

    .line 231
    :cond_8a
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    .line 232
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v1

    .line 233
    :try_start_95
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v2, v0, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 234
    monitor-exit v1
    :try_end_9d
    .catchall {:try_start_95 .. :try_end_9d} :catchall_ce

    .line 235
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    .line 237
    new-instance v0, Lcom/android/server/notification/ZenModeHelper$SettingsObserver;

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-direct {v0, p0, v1}, Lcom/android/server/notification/ZenModeHelper$SettingsObserver;-><init>(Lcom/android/server/notification/ZenModeHelper;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mSettingsObserver:Lcom/android/server/notification/ZenModeHelper$SettingsObserver;

    .line 238
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mSettingsObserver:Lcom/android/server/notification/ZenModeHelper$SettingsObserver;

    invoke-virtual {v0}, Lcom/android/server/notification/ZenModeHelper$SettingsObserver;->observe()V

    .line 239
    new-instance v0, Lcom/android/server/notification/ZenModeFiltering;

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/notification/ZenModeFiltering;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    .line 240
    new-instance v0, Lcom/android/server/notification/ZenModeConditions;

    invoke-direct {v0, p0, p4}, Lcom/android/server/notification/ZenModeConditions;-><init>(Lcom/android/server/notification/ZenModeHelper;Lcom/android/server/notification/ConditionProviders;)V

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConditions:Lcom/android/server/notification/ZenModeConditions;

    .line 241
    invoke-virtual {p4}, Lcom/android/server/notification/ConditionProviders;->getConfig()Lcom/android/server/notification/ManagedServices$Config;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mServiceConfig:Lcom/android/server/notification/ManagedServices$Config;

    .line 242
    iput-object p5, p0, Lcom/android/server/notification/ZenModeHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    .line 243
    iput-object p6, p0, Lcom/android/server/notification/ZenModeHelper;->mZenModeEventLogger:Lcom/android/server/notification/ZenModeEventLogger;

    .line 244
    return-void

    .line 234
    :catchall_ce
    move-exception v0

    :try_start_cf
    monitor-exit v1
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_ce

    throw v0
.end method

.method private applyConsolidatedDeviceEffects(I)V
    .registers 5
    .param p1, "source"    # I

    .line 2145
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 2146
    return-void

    .line 2150
    :cond_7
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2151
    :try_start_a
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDeviceEffectsApplier:Landroid/service/notification/DeviceEffectsApplier;

    .line 2152
    .local v1, "applier":Landroid/service/notification/DeviceEffectsApplier;
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 2153
    .local v2, "effects":Landroid/service/notification/ZenDeviceEffects;
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_15

    .line 2154
    if-eqz v1, :cond_14

    .line 2155
    invoke-interface {v1, v2, p1}, Landroid/service/notification/DeviceEffectsApplier;->apply(Landroid/service/notification/ZenDeviceEffects;I)V

    .line 2157
    :cond_14
    return-void

    .line 2153
    .end local v1    # "applier":Landroid/service/notification/DeviceEffectsApplier;
    .end local v2    # "effects":Landroid/service/notification/ZenDeviceEffects;
    :catchall_15
    move-exception v1

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v1
.end method

.method private applyCustomPolicy(Landroid/service/notification/ZenPolicy;Landroid/service/notification/ZenModeConfig$ZenRule;Z)V
    .registers 7
    .param p1, "policy"    # Landroid/service/notification/ZenPolicy;
    .param p2, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p3, "useManualConfig"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 2056
    iget v0, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1c

    .line 2057
    new-instance v0, Landroid/service/notification/ZenPolicy$Builder;

    invoke-direct {v0}, Landroid/service/notification/ZenPolicy$Builder;-><init>()V

    .line 2058
    invoke-virtual {v0}, Landroid/service/notification/ZenPolicy$Builder;->disallowAllSounds()Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2059
    invoke-virtual {v0, v2}, Landroid/service/notification/ZenPolicy$Builder;->allowPriorityChannels(Z)Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2060
    invoke-virtual {v0}, Landroid/service/notification/ZenPolicy$Builder;->build()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    .line 2057
    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    goto/16 :goto_8e

    .line 2061
    :cond_1c
    iget v0, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3f

    .line 2062
    new-instance v0, Landroid/service/notification/ZenPolicy$Builder;

    invoke-direct {v0}, Landroid/service/notification/ZenPolicy$Builder;-><init>()V

    .line 2063
    invoke-virtual {v0}, Landroid/service/notification/ZenPolicy$Builder;->disallowAllSounds()Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2064
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/service/notification/ZenPolicy$Builder;->allowAlarms(Z)Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2065
    invoke-virtual {v0, v1}, Landroid/service/notification/ZenPolicy$Builder;->allowMedia(Z)Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2066
    invoke-virtual {v0, v2}, Landroid/service/notification/ZenPolicy$Builder;->allowPriorityChannels(Z)Landroid/service/notification/ZenPolicy$Builder;

    move-result-object v0

    .line 2067
    invoke-virtual {v0}, Landroid/service/notification/ZenPolicy$Builder;->build()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    .line 2062
    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    goto :goto_8e

    .line 2068
    :cond_3f
    iget-object v0, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-eqz v0, :cond_49

    .line 2069
    iget-object v0, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    goto :goto_8e

    .line 2071
    :cond_49
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 2072
    if-eqz p3, :cond_5b

    .line 2074
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    goto :goto_8e

    .line 2080
    :cond_5b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "active automatic rule found with no specified policy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ZenModeHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 2081
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 2082
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    :goto_79
    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    goto :goto_81

    :cond_7e
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    goto :goto_79

    .line 2081
    :goto_81
    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    goto :goto_8e

    .line 2086
    :cond_85
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/service/notification/ZenPolicy;->apply(Landroid/service/notification/ZenPolicy;)V

    .line 2089
    :goto_8e
    return-void
.end method

.method private cleanUpZenRules()V
    .registers 10

    .line 1807
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    move-result-object v0

    sget-object v1, Lcom/android/server/notification/ZenModeHelper;->DELETED_RULE_KEPT_FOR:Ljava/time/Duration;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v0

    .line 1808
    .local v0, "keptRuleThreshold":Ljava/time/Instant;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1809
    :try_start_f
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v2}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v2

    .line 1811
    .local v2, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v3, v2, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-direct {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->deleteRulesWithoutOwner(Landroid/util/ArrayMap;)V

    .line 1812
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 1813
    iget-object v3, v2, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-direct {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->deleteRulesWithoutOwner(Landroid/util/ArrayMap;)V

    .line 1814
    iget-object v3, v2, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_2d
    if-ltz v3, :cond_4e

    .line 1815
    iget-object v4, v2, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1816
    .local v4, "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->deletionInstant:Ljava/time/Instant;

    if-eqz v5, :cond_46

    iget-object v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->deletionInstant:Ljava/time/Instant;

    .line 1817
    invoke-virtual {v5, v0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result v5

    if-eqz v5, :cond_4b

    goto :goto_46

    .line 1827
    .end local v2    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v3    # "i":I
    .end local v4    # "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :catchall_44
    move-exception v2

    goto :goto_63

    .line 1818
    .restart local v2    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .restart local v3    # "i":I
    .restart local v4    # "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_46
    :goto_46
    iget-object v5, v2, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 1814
    .end local v4    # "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_4b
    add-int/lit8 v3, v3, -0x1

    goto :goto_2d

    .line 1823
    .end local v3    # "i":I
    :cond_4e
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v2, v3}, Landroid/service/notification/ZenModeConfig;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    .line 1824
    const-string v7, "cleanUpZenRules"

    const/16 v8, 0x3e8

    const/4 v5, 0x0

    const/4 v6, 0x5

    move-object v3, p0

    move-object v4, v2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 1827
    .end local v2    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :cond_61
    monitor-exit v1

    .line 1828
    return-void

    .line 1827
    :goto_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_f .. :try_end_64} :catchall_44

    throw v2
.end method

.method private computeZenMode()I
    .registers 8

    .line 2033
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2034
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_c

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2051
    :catchall_a
    move-exception v1

    goto :goto_69

    .line 2035
    :cond_c
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->isManualActive()Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iget v1, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    monitor-exit v0

    return v1

    .line 2036
    :cond_1c
    const/4 v1, 0x0

    .line 2037
    .local v1, "zen":I
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v2, v2, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 2038
    .local v3, "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v4

    if-eqz v4, :cond_66

    .line 2039
    iget v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    invoke-static {v4}, Lcom/android/server/notification/ZenModeHelper;->zenSeverity(I)I

    move-result v4

    invoke-static {v1}, Lcom/android/server/notification/ZenModeHelper;->zenSeverity(I)I

    move-result v5

    if-le v4, v5, :cond_66

    .line 2041
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "zen_settings_suggestion_viewed"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_63

    .line 2043
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v5, "show_zen_settings_suggestion"

    invoke-static {v4, v5, v6}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2046
    :cond_63
    iget v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    move v1, v4

    .line 2049
    .end local v3    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_66
    goto :goto_29

    .line 2050
    :cond_67
    monitor-exit v0

    return v1

    .line 2051
    .end local v1    # "zen":I
    :goto_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_3 .. :try_end_6a} :catchall_a

    throw v1
.end method

.method private deleteRulesWithoutOwner(Landroid/util/ArrayMap;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Landroid/service/notification/ZenModeConfig$ZenRule;",
            ">;)V"
        }
    .end annotation

    .line 1831
    .local p1, "ruleList":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    move-result-wide v0

    goto :goto_11

    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1832
    .local v0, "currentTime":J
    :goto_11
    if-eqz p1, :cond_48

    .line 1833
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_19
    if-ltz v2, :cond_48

    .line 1834
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1835
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-wide v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    sub-long v4, v0, v4

    const-wide/32 v6, 0xf731400

    cmp-long v4, v6, v4

    if-gez v4, :cond_45

    .line 1837
    :try_start_2c
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_40

    .line 1838
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x400000

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_3d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2c .. :try_end_3d} :catch_3e

    goto :goto_40

    .line 1840
    :catch_3e
    move-exception v4

    goto :goto_41

    .line 1842
    :cond_40
    :goto_40
    goto :goto_45

    .line 1840
    :goto_41
    nop

    .line 1841
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {p1, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 1833
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v4    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_45
    :goto_45
    add-int/lit8 v2, v2, -0x1

    goto :goto_19

    .line 1846
    .end local v2    # "i":I
    :cond_48
    return-void
.end method

.method private dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "id"    # Ljava/lang/String;
    .param p4, "status"    # I

    .line 2321
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 2322
    .local v1, "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/android/server/notification/ZenModeHelper$Callback;->onAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    .line 2323
    .end local v1    # "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    goto :goto_6

    .line 2324
    :cond_16
    return-void
.end method

.method private dispatchOnConfigChanged()V
    .registers 3

    .line 2296
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 2297
    .local v1, "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    invoke-virtual {v1}, Lcom/android/server/notification/ZenModeHelper$Callback;->onConfigChanged()V

    .line 2298
    .end local v1    # "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    goto :goto_6

    .line 2299
    :cond_16
    return-void
.end method

.method private dispatchOnConsolidatedPolicyChanged(Landroid/app/NotificationManager$Policy;)V
    .registers 4
    .param p1, "newConsolidatedPolicy"    # Landroid/app/NotificationManager$Policy;

    .line 2308
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 2309
    .local v1, "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    invoke-virtual {v1, p1}, Lcom/android/server/notification/ZenModeHelper$Callback;->onConsolidatedPolicyChanged(Landroid/app/NotificationManager$Policy;)V

    .line 2310
    .end local v1    # "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    goto :goto_6

    .line 2311
    :cond_16
    return-void
.end method

.method private dispatchOnPolicyChanged(Landroid/app/NotificationManager$Policy;)V
    .registers 4
    .param p1, "newPolicy"    # Landroid/app/NotificationManager$Policy;

    .line 2302
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 2303
    .local v1, "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    invoke-virtual {v1, p1}, Lcom/android/server/notification/ZenModeHelper$Callback;->onPolicyChanged(Landroid/app/NotificationManager$Policy;)V

    .line 2304
    .end local v1    # "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    goto :goto_6

    .line 2305
    :cond_16
    return-void
.end method

.method private dispatchOnZenModeChanged()V
    .registers 3

    .line 2314
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 2315
    .local v1, "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    invoke-virtual {v1}, Lcom/android/server/notification/ZenModeHelper$Callback;->onZenModeChanged()V

    .line 2316
    .end local v1    # "callback":Lcom/android/server/notification/ZenModeHelper$Callback;
    goto :goto_6

    .line 2317
    :cond_16
    return-void
.end method

.method private static doesOriginAlwaysUpdateValues(I)Z
    .registers 2
    .param p0, "origin"    # I

    .line 1279
    const/4 v0, 0x3

    if-eq p0, v0, :cond_6

    const/4 v0, 0x5

    if-ne p0, v0, :cond_7

    :cond_6
    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_a

    :goto_9
    const/4 v0, 0x1

    :goto_a
    return v0
.end method

.method private drawableResIdToResName(Ljava/lang/String;I)Ljava/lang/String;
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "resId"    # I

    .line 2668
    const-string v0, "Resource name for ID="

    const-string v1, "ZenModeHelper"

    const/4 v2, 0x0

    if-nez p2, :cond_8

    .line 2669
    return-object v2

    .line 2671
    :cond_8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2673
    :try_start_b
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v3

    .line 2674
    .local v3, "res":Landroid/content/res/Resources;
    invoke-virtual {v3, p2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v4

    .line 2675
    .local v4, "resourceName":Ljava/lang/String;
    if-eqz v4, :cond_4d

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x3e8

    if-le v5, v6, :cond_4d

    .line 2676
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " in package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " is too long ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2677
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "); ignoring it"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2676
    invoke-static {v1, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_4a} :catch_4b
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_b .. :try_end_4a} :catch_4b

    .line 2678
    return-object v2

    .line 2681
    .end local v3    # "res":Landroid/content/res/Resources;
    .end local v4    # "resourceName":Ljava/lang/String;
    :catch_4b
    move-exception v3

    goto :goto_4e

    .line 2680
    .restart local v3    # "res":Landroid/content/res/Resources;
    .restart local v4    # "resourceName":Ljava/lang/String;
    :cond_4d
    return-object v4

    .line 2681
    .end local v3    # "res":Landroid/content/res/Resources;
    .end local v4    # "resourceName":Ljava/lang/String;
    :goto_4e
    nop

    .line 2682
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " not found in package "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Resource IDs may change when the application is upgraded, and the system may not be able to find the correct resource."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2685
    return-object v2
.end method

.method private drawableResNameToResId(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "resourceName"    # Ljava/lang/String;

    .line 2655
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 2656
    return v1

    .line 2659
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    .line 2660
    .local v0, "res":Landroid/content/res/Resources;
    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_13} :catch_14

    return v1

    .line 2661
    .end local v0    # "res":Landroid/content/res/Resources;
    :catch_14
    move-exception v0

    .line 2662
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "ZenModeHelper"

    const-string v3, "cannot load rule icon for pkg"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2664
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v1
.end method

.method private static dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Landroid/service/notification/ZenModeConfig;)V
    .registers 5
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "var"    # Ljava/lang/String;
    .param p3, "config"    # Landroid/service/notification/ZenModeConfig;

    .line 1642
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(C)V

    .line 1643
    invoke-virtual {p0, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1644
    return-void
.end method

.method private static findMatchingRules(Landroid/service/notification/ZenModeConfig;Landroid/net/Uri;Landroid/service/notification/Condition;)Ljava/util/List;
    .registers 7
    .param p0, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p1, "id"    # Landroid/net/Uri;
    .param p2, "condition"    # Landroid/service/notification/Condition;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/service/notification/ZenModeConfig;",
            "Landroid/net/Uri;",
            "Landroid/service/notification/Condition;",
            ")",
            "Ljava/util/List<",
            "Landroid/service/notification/ZenModeConfig$ZenRule;",
            ">;"
        }
    .end annotation

    .line 956
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 957
    .local v0, "matchingRules":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    iget-object v1, p0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-static {p1, p2, v1}, Lcom/android/server/notification/ZenModeHelper;->ruleMatches(Landroid/net/Uri;Landroid/service/notification/Condition;Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 958
    iget-object v1, p0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 960
    :cond_13
    iget-object v1, p0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 961
    .local v2, "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {p1, p2, v2}, Lcom/android/server/notification/ZenModeHelper;->ruleMatches(Landroid/net/Uri;Landroid/service/notification/Condition;Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 962
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 964
    .end local v2    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_33
    goto :goto_1d

    .line 966
    :cond_34
    :goto_34
    return-object v0
.end method

.method private getActivityInfo(Landroid/content/ComponentName;)Landroid/content/pm/ActivityInfo;
    .registers 8
    .param p1, "configActivity"    # Landroid/content/ComponentName;

    .line 1096
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1097
    .local v0, "queryIntent":Landroid/content/Intent;
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1098
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 1101
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 1098
    const/16 v3, 0x81

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/pm/PackageManager;->queryIntentActivitiesAsUser(Landroid/content/Intent;II)Ljava/util/List;

    move-result-object v1

    .line 1102
    .local v1, "installedComponents":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_26

    .line 1103
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .local v3, "count":I
    if-ge v2, v3, :cond_26

    .line 1104
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 1105
    .local v4, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    return-object v5

    .line 1108
    .end local v2    # "i":I
    .end local v3    # "count":I
    .end local v4    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    :cond_26
    const/4 v2, 0x0

    return-object v2
.end method

.method private static getNotificationPolicy(Landroid/service/notification/ZenModeConfig;)Landroid/app/NotificationManager$Policy;
    .registers 2
    .param p0, "config"    # Landroid/service/notification/ZenModeConfig;

    .line 1762
    if-nez p0, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    :goto_8
    return-object v0
.end method

.method private getPackageRuleCount(Ljava/lang/String;)I
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;

    .line 1003
    if-nez p1, :cond_4

    .line 1004
    const/4 v0, 0x0

    return v0

    .line 1006
    :cond_4
    const/4 v0, 0x0

    .line 1007
    .local v0, "count":I
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1008
    :try_start_8
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v2, v2, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1009
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 1010
    add-int/lit8 v0, v0, 0x1

    .line 1012
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_2c
    goto :goto_14

    .line 1013
    :catchall_2d
    move-exception v2

    goto :goto_31

    :cond_2f
    monitor-exit v1

    .line 1014
    return v0

    .line 1013
    :goto_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_2d

    throw v2
.end method

.method private getPackageUid(Ljava/lang/String;I)I
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "user"    # I

    .line 2424
    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2425
    const/16 v0, 0x3e8

    return v0

    .line 2427
    :cond_b
    invoke-static {p1, p2}, Lcom/android/server/notification/ZenModeHelper;->getPackageUserKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 2428
    .local v0, "key":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mRulesUidCache:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_28

    .line 2430
    :try_start_17
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mRulesUidCache:Landroid/util/ArrayMap;

    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v2, p1, p2}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_26} :catch_27

    .line 2432
    goto :goto_28

    .line 2431
    :catch_27
    move-exception v1

    .line 2434
    :cond_28
    :goto_28
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mRulesUidCache:Landroid/util/ArrayMap;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method private static getPackageUserKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "user"    # I

    .line 2438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getPreviousRingerModeSetting()I
    .registers 4

    .line 1989
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "zen_mode_ringer_level"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getServiceInfo(Landroid/content/ComponentName;)Landroid/content/pm/ServiceInfo;
    .registers 10
    .param p1, "owner"    # Landroid/content/ComponentName;

    .line 1077
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1078
    .local v0, "queryIntent":Landroid/content/Intent;
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 1079
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 1082
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 1079
    const/16 v3, 0x84

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/pm/PackageManager;->queryIntentServicesAsUser(Landroid/content/Intent;II)Ljava/util/List;

    move-result-object v1

    .line 1083
    .local v1, "installedServices":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v1, :cond_36

    .line 1084
    const/4 v2, 0x0

    .local v2, "i":I
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .local v3, "count":I
    :goto_1b
    if-ge v2, v3, :cond_36

    .line 1085
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 1086
    .local v4, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 1087
    .local v5, "info":Landroid/content/pm/ServiceInfo;
    iget-object v6, p0, Lcom/android/server/notification/ZenModeHelper;->mServiceConfig:Lcom/android/server/notification/ManagedServices$Config;

    iget-object v6, v6, Lcom/android/server/notification/ManagedServices$Config;->bindPermission:Ljava/lang/String;

    iget-object v7, v5, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_32

    .line 1088
    return-object v5

    .line 1087
    :cond_32
    nop

    .line 1084
    .end local v4    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    .end local v5    # "info":Landroid/content/pm/ServiceInfo;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 1092
    .end local v2    # "i":I
    .end local v3    # "count":I
    :cond_36
    const/4 v2, 0x0

    return-object v2
.end method

.method private getZenModeSetting()I
    .registers 4

    .line 1977
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "zen_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static implicitRuleId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "forPackage"    # Ljava/lang/String;

    .line 789
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "implicit_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static isImplicitRuleId(Ljava/lang/String;)Z
    .registers 2
    .param p0, "ruleId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 793
    const-string/jumbo v0, "implicit_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$newImplicitZenRule$0(Ljava/lang/String;Landroid/service/notification/ZenModeConfig$ZenRule;)V
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 761
    :try_start_0
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 762
    .local v0, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 763
    iget v1, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-direct {p0, p1, v1}, Lcom/android/server/notification/ZenModeHelper;->drawableResIdToResName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;
    :try_end_1b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 768
    .end local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    goto :goto_28

    .line 764
    :catch_1c
    move-exception v0

    .line 766
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v1, "ZenModeHelper"

    const-string v2, "Package not found for creating implicit zen rule"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    const-string v1, "Unknown"

    iput-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 769
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_28
    return-void
.end method

.method private loadConfigForUser(ILjava/lang/String;)V
    .registers 12
    .param p1, "user"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 361
    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mUser:I

    if-eq v0, p1, :cond_6

    if-gez p1, :cond_8

    :cond_6
    goto/16 :goto_85

    .line 362
    :cond_8
    iput p1, p0, Lcom/android/server/notification/ZenModeHelper;->mUser:I

    .line 363
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_27

    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " u="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    :cond_27
    const/4 v0, 0x0

    .line 365
    .local v0, "config":Landroid/service/notification/ZenModeConfig;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v1

    .line 366
    :try_start_2b
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_43

    .line 367
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v2}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v2

    move-object v0, v2

    goto :goto_43

    .line 369
    :catchall_41
    move-exception v2

    goto :goto_83

    :cond_43
    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_2b .. :try_end_44} :catchall_41

    .line 370
    if-nez v0, :cond_6d

    .line 371
    sget-boolean v1, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v1, :cond_63

    const-string v1, "ZenModeHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " generating default config for user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    :cond_63
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v0

    .line 373
    iput p1, v0, Landroid/service/notification/ZenModeConfig;->user:I

    move-object v7, v0

    goto :goto_6e

    .line 370
    :cond_6d
    move-object v7, v0

    .line 375
    .end local v0    # "config":Landroid/service/notification/ZenModeConfig;
    .local v7, "config":Landroid/service/notification/ZenModeConfig;
    :goto_6e
    iget-object v8, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v8

    .line 376
    const/4 v4, 0x2

    const/16 v6, 0x3e8

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, v7

    move-object v5, p2

    :try_start_78
    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 378
    monitor-exit v8
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_80

    .line 379
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->cleanUpZenRules()V

    .line 380
    return-void

    .line 378
    :catchall_80
    move-exception v0

    :try_start_81
    monitor-exit v8
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_80

    throw v0

    .line 369
    .end local v7    # "config":Landroid/service/notification/ZenModeConfig;
    .restart local v0    # "config":Landroid/service/notification/ZenModeConfig;
    :goto_83
    :try_start_83
    monitor-exit v1
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_41

    throw v2

    .line 361
    .end local v0    # "config":Landroid/service/notification/ZenModeConfig;
    :goto_85
    return-void
.end method

.method private maybePreserveRemovedRule(Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig$ZenRule;I)V
    .registers 7
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "ruleToRemove"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p3, "origin"    # I

    .line 859
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 860
    return-void

    .line 867
    :cond_7
    const/4 v0, 0x4

    if-ne p3, v0, :cond_37

    invoke-virtual {p2}, Landroid/service/notification/ZenModeConfig$ZenRule;->canBeUpdatedByApp()Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 868
    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37

    .line 869
    invoke-static {p2}, Landroid/service/notification/ZenModeConfig;->deletedRuleKey(Landroid/service/notification/ZenModeConfig$ZenRule;)Ljava/lang/String;

    move-result-object v0

    .line 870
    .local v0, "deletedKey":Ljava/lang/String;
    if-eqz v0, :cond_37

    .line 871
    invoke-virtual {p2}, Landroid/service/notification/ZenModeConfig$ZenRule;->copy()Landroid/service/notification/ZenModeConfig$ZenRule;

    move-result-object v1

    .line 872
    .local v1, "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-static {v2}, Ljava/time/Instant;->now(Ljava/time/Clock;)Ljava/time/Instant;

    move-result-object v2

    iput-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->deletionInstant:Ljava/time/Instant;

    .line 874
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 875
    const/4 v2, 0x0

    iput-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 877
    iget-object v2, p1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    .end local v0    # "deletedKey":Ljava/lang/String;
    .end local v1    # "deletedRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_37
    return-void
.end method

.method private static maybeReplaceDefaultRule(Landroid/service/notification/ZenModeConfig;Landroid/app/AutomaticZenRule;)V
    .registers 5
    .param p0, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p1, "addedRule"    # Landroid/app/AutomaticZenRule;

    .line 536
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 537
    return-void

    .line 539
    :cond_7
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_29

    .line 544
    iget-object v0, p0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    const-string v1, "EVERY_NIGHT_DEFAULT_RULE"

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 546
    .local v0, "sleepingRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v0, :cond_29

    iget-boolean v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    if-nez v2, :cond_29

    .line 548
    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig$ZenRule;->canBeUpdatedByApp()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 549
    iget-object v2, p0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    .end local v0    # "sleepingRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_29
    return-void
.end method

.method private maybeRestoreRemovedRule(Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/app/AutomaticZenRule;I)Landroid/service/notification/ZenModeConfig$ZenRule;
    .registers 13
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "ruleToAdd"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p3, "azrToAdd"    # Landroid/app/AutomaticZenRule;
    .param p4, "origin"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 506
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 507
    return-object p2

    .line 509
    :cond_7
    invoke-static {p2}, Landroid/service/notification/ZenModeConfig;->deletedRuleKey(Landroid/service/notification/ZenModeConfig$ZenRule;)Ljava/lang/String;

    move-result-object v0

    .line 510
    .local v0, "deletedKey":Ljava/lang/String;
    if-nez v0, :cond_e

    .line 513
    return-object p2

    .line 515
    :cond_e
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 516
    .local v1, "ruleToRestore":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-nez v1, :cond_19

    .line 517
    return-object p2

    .line 522
    :cond_19
    iget-object v2, p1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    const/4 v2, 0x0

    iput-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->deletionInstant:Ljava/time/Instant;

    .line 525
    const/4 v2, 0x4

    if-eq p4, v2, :cond_25

    .line 526
    return-object p2

    .line 531
    :cond_25
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p3

    move-object v5, v1

    move v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->populateZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;Landroid/service/notification/ZenModeConfig$ZenRule;IZ)Z

    .line 532
    return-object v1
.end method

.method private newImplicitZenRule(Ljava/lang/String;)Landroid/service/notification/ZenModeConfig$ZenRule;
    .registers 7
    .param p1, "pkg"    # Ljava/lang/String;

    .line 754
    new-instance v0, Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-direct {v0}, Landroid/service/notification/ZenModeConfig$ZenRule;-><init>()V

    .line 755
    .local v0, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {p1}, Lcom/android/server/notification/ZenModeHelper;->implicitRuleId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    .line 756
    iput-object p1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 757
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-virtual {v1}, Ljava/time/Clock;->millis()J

    move-result-wide v1

    iput-wide v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    .line 759
    new-instance v1, Lcom/android/server/notification/ZenModeHelper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/notification/ZenModeHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/notification/ZenModeHelper;Ljava/lang/String;Landroid/service/notification/ZenModeConfig$ZenRule;)V

    invoke-static {v1}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 771
    const/4 v1, 0x0

    iput v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 772
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    iget-object v3, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const v4, 0x1040a8f

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 774
    const/4 v2, 0x0

    iput-object v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 775
    new-instance v3, Landroid/net/Uri$Builder;

    invoke-direct {v3}, Landroid/net/Uri$Builder;-><init>()V

    .line 776
    const-string v4, "condition"

    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 777
    const-string v4, "android"

    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 778
    const-string/jumbo v4, "implicit"

    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 779
    invoke-virtual {v3, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    .line 780
    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    .line 781
    const/4 v3, 0x1

    iput-boolean v3, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 782
    iput-boolean v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->modified:Z

    .line 783
    iput-object v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    .line 784
    iput-object v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    .line 785
    return-object v0
.end method

.method private populateZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;Landroid/service/notification/ZenModeConfig$ZenRule;IZ)Z
    .registers 22
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "azr"    # Landroid/app/AutomaticZenRule;
    .param p3, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p4, "origin"    # I
    .param p5, "isNew"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 1132
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_185

    .line 1133
    const/4 v5, 0x0

    .line 1135
    .local v5, "modified":Z
    if-eqz v4, :cond_2d

    .line 1136
    invoke-static {}, Landroid/service/notification/ZenModeConfig;->newRuleId()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    .line 1137
    iget-object v9, v0, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-virtual {v9}, Ljava/time/Clock;->millis()J

    move-result-wide v9

    iput-wide v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    .line 1138
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v9

    iput-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    .line 1139
    iput-object v1, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 1140
    const/4 v5, 0x1

    .line 1143
    :cond_2d
    iget-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConditionId()Landroid/net/Uri;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_40

    .line 1144
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConditionId()Landroid/net/Uri;

    move-result-object v9

    iput-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    .line 1145
    const/4 v5, 0x1

    .line 1147
    :cond_40
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v9

    const/4 v10, 0x3

    if-eqz v9, :cond_6f

    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v9

    if-eqz v9, :cond_6f

    if-nez v4, :cond_6f

    if-ne v3, v10, :cond_6f

    iget-boolean v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1149
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v11

    if-ne v9, v11, :cond_6f

    iget-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    if-eqz v9, :cond_6f

    iget-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    if-eqz v9, :cond_6f

    iget-object v9, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    iget-object v11, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    iget-object v11, v11, Landroid/service/notification/Condition;->id:Landroid/net/Uri;

    .line 1151
    invoke-virtual {v9, v11}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6f

    move v9, v8

    goto :goto_70

    :cond_6f
    move v9, v7

    :goto_70
    nop

    .line 1152
    .local v9, "shouldPreserveCondition":Z
    if-nez v9, :cond_75

    .line 1154
    iput-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 1157
    :cond_75
    iget-boolean v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v11

    if-eq v6, v11, :cond_86

    .line 1158
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v6

    iput-boolean v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1159
    iput-boolean v7, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 1160
    const/4 v5, 0x1

    .line 1162
    :cond_86
    iget-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v11

    invoke-static {v6, v11}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_99

    .line 1163
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v6

    iput-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    .line 1164
    const/4 v5, 0x1

    .line 1166
    :cond_99
    iget-boolean v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->allowManualInvocation:Z

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isManualInvocationAllowed()Z

    move-result v11

    if-eq v6, v11, :cond_a8

    .line 1167
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isManualInvocationAllowed()Z

    move-result v6

    iput-boolean v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->allowManualInvocation:Z

    .line 1168
    const/4 v5, 0x1

    .line 1170
    :cond_a8
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v6

    if-nez v6, :cond_c3

    .line 1171
    iget-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getIconResId()I

    move-result v11

    invoke-direct {v0, v6, v11}, Lcom/android/server/notification/ZenModeHelper;->drawableResIdToResName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 1172
    .local v6, "iconResName":Ljava/lang/String;
    iget-object v11, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;

    invoke-static {v11, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c3

    .line 1173
    iput-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;

    .line 1174
    const/4 v5, 0x1

    .line 1177
    .end local v6    # "iconResName":Ljava/lang/String;
    :cond_c3
    iget-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getTriggerDescription()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d6

    .line 1178
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getTriggerDescription()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 1179
    const/4 v5, 0x1

    .line 1181
    :cond_d6
    iget v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getType()I

    move-result v11

    if-eq v6, v11, :cond_e5

    .line 1182
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getType()I

    move-result v6

    iput v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 1183
    const/4 v5, 0x1

    .line 1186
    :cond_e5
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isModified()Z

    move-result v6

    iput-boolean v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->modified:Z

    .line 1193
    iget-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 1194
    .local v6, "previousName":Ljava/lang/String;
    if-nez v4, :cond_fa

    invoke-static/range {p4 .. p4}, Lcom/android/server/notification/ZenModeHelper;->doesOriginAlwaysUpdateValues(I)Z

    move-result v11

    if-nez v11, :cond_fa

    iget v11, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    and-int/2addr v11, v8

    if-nez v11, :cond_108

    .line 1196
    :cond_fa
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 1197
    iget-object v11, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    invoke-static {v11, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    xor-int/2addr v11, v8

    or-int/2addr v5, v11

    .line 1204
    :cond_108
    if-nez v4, :cond_119

    invoke-static/range {p4 .. p4}, Lcom/android/server/notification/ZenModeHelper;->doesOriginAlwaysUpdateValues(I)Z

    move-result v11

    if-nez v11, :cond_119

    .line 1205
    invoke-virtual/range {p3 .. p3}, Landroid/service/notification/ZenModeConfig$ZenRule;->canBeUpdatedByApp()Z

    move-result v11

    if-eqz v11, :cond_117

    goto :goto_119

    :cond_117
    move v11, v7

    goto :goto_11a

    :cond_119
    :goto_119
    move v11, v8

    :goto_11a
    nop

    .line 1208
    .local v11, "updateValues":Z
    if-nez v11, :cond_11e

    .line 1209
    return v5

    .line 1213
    :cond_11e
    if-ne v3, v10, :cond_122

    move v10, v8

    goto :goto_123

    :cond_122
    move v10, v7

    .line 1215
    .local v10, "updateBitmask":Z
    :goto_123
    if-eqz v10, :cond_134

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_134

    .line 1216
    iget v12, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    or-int/2addr v12, v8

    iput v12, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    .line 1218
    :cond_134
    nop

    .line 1219
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getInterruptionFilter()I

    move-result v12

    .line 1218
    invoke-static {v12, v7}, Landroid/app/NotificationManager;->zenModeFromInterruptionFilter(II)I

    move-result v12

    .line 1220
    .local v12, "newZenMode":I
    iget v13, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    if-eq v13, v12, :cond_14c

    .line 1221
    iput v12, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1222
    if-eqz v10, :cond_14b

    .line 1223
    iget v13, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    or-int/lit8 v13, v13, 0x2

    iput v13, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    .line 1225
    :cond_14b
    const/4 v5, 0x1

    .line 1228
    :cond_14c
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v13

    const/4 v14, 0x4

    if-eqz v13, :cond_16f

    .line 1229
    iget-object v13, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getIconResId()I

    move-result v15

    invoke-direct {v0, v13, v15}, Lcom/android/server/notification/ZenModeHelper;->drawableResIdToResName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    .line 1230
    .local v13, "iconResName":Ljava/lang/String;
    iget-object v15, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;

    invoke-static {v15, v13}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_16f

    .line 1231
    iput-object v13, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;

    .line 1232
    if-eqz v10, :cond_16e

    .line 1233
    iget v15, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    or-int/2addr v15, v14

    iput v15, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    .line 1235
    :cond_16e
    const/4 v5, 0x1

    .line 1240
    .end local v13    # "iconResName":Ljava/lang/String;
    :cond_16f
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v13

    invoke-direct {v0, v2, v13, v10, v4}, Lcom/android/server/notification/ZenModeHelper;->updatePolicy(Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/service/notification/ZenPolicy;ZZ)Z

    move-result v13

    or-int/2addr v5, v13

    .line 1243
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getDeviceEffects()Landroid/service/notification/ZenDeviceEffects;

    move-result-object v13

    if-ne v3, v14, :cond_17f

    move v7, v8

    :cond_17f
    invoke-static {v2, v13, v7, v10}, Lcom/android/server/notification/ZenModeHelper;->updateZenDeviceEffects(Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/service/notification/ZenDeviceEffects;ZZ)Z

    move-result v7

    or-int/2addr v5, v7

    .line 1246
    return v5

    .line 1248
    .end local v5    # "modified":Z
    .end local v6    # "previousName":Ljava/lang/String;
    .end local v9    # "shouldPreserveCondition":Z
    .end local v10    # "updateBitmask":Z
    .end local v11    # "updateValues":Z
    .end local v12    # "newZenMode":I
    :cond_185
    iget-boolean v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v9

    if-eq v5, v9, :cond_18f

    .line 1249
    iput-boolean v7, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 1251
    :cond_18f
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 1252
    iput-object v6, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 1253
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConditionId()Landroid/net/Uri;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    .line 1254
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v5

    iput-boolean v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1255
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isModified()Z

    move-result v5

    iput-boolean v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->modified:Z

    .line 1256
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1257
    nop

    .line 1258
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getInterruptionFilter()I

    move-result v5

    .line 1257
    invoke-static {v5, v7}, Landroid/app/NotificationManager;->zenModeFromInterruptionFilter(II)I

    move-result v5

    iput v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1259
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    .line 1261
    if-eqz v4, :cond_1d6

    .line 1262
    invoke-static {}, Landroid/service/notification/ZenModeConfig;->newRuleId()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    .line 1263
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    .line 1264
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v5

    iput-object v5, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    .line 1265
    iput-object v1, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 1269
    :cond_1d6
    return v8
.end method

.method private readDefaultConfig(Landroid/content/res/Resources;)Landroid/service/notification/ZenModeConfig;
    .registers 6
    .param p1, "resources"    # Landroid/content/res/Resources;

    .line 2327
    const/4 v0, 0x0

    .line 2329
    .local v0, "parser":Landroid/content/res/XmlResourceParser;
    const v1, 0x1170008

    :try_start_4
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1

    move-object v0, v1

    .line 2330
    :goto_9
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_24

    .line 2331
    invoke-static {v0}, Lcom/android/internal/util/XmlUtils;->makeTyped(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v1

    invoke-static {v1}, Landroid/service/notification/ZenModeConfig;->readXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/service/notification/ZenModeConfig;

    move-result-object v1
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_18} :catch_22
    .catchall {:try_start_4 .. :try_end_18} :catchall_20

    .line 2332
    .local v1, "config":Landroid/service/notification/ZenModeConfig;
    if-eqz v1, :cond_1e

    .line 2337
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 2332
    return-object v1

    :cond_1e
    nop

    .line 2333
    .end local v1    # "config":Landroid/service/notification/ZenModeConfig;
    goto :goto_9

    .line 2337
    :catchall_20
    move-exception v1

    goto :goto_39

    .line 2334
    :catch_22
    move-exception v1

    goto :goto_29

    .line 2337
    :cond_24
    nop

    :goto_25
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 2338
    goto :goto_33

    .line 2334
    :goto_29
    nop

    .line 2335
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2a
    const-string v2, "ZenModeHelper"

    const-string v3, "Error reading default zen mode config from resource"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_20

    .line 2337
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    goto :goto_25

    .line 2339
    :goto_33
    new-instance v1, Landroid/service/notification/ZenModeConfig;

    invoke-direct {v1}, Landroid/service/notification/ZenModeConfig;-><init>()V

    return-object v1

    .line 2337
    :goto_39
    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 2338
    throw v1
.end method

.method private static requirePublicOrigin(Ljava/lang/String;I)V
    .registers 5
    .param p0, "method"    # Ljava/lang/String;
    .param p1, "origin"    # I

    .line 2691
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 2692
    return-void

    .line 2694
    :cond_7
    const/4 v0, 0x4

    if-eq p1, v0, :cond_10

    const/4 v0, 0x5

    if-eq p1, v0, :cond_10

    const/4 v0, 0x3

    if-ne p1, v0, :cond_11

    :cond_10
    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :goto_13
    const/4 v0, 0x1

    .line 2698
    :goto_14
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 2694
    const-string v2, "Expected one of UPDATE_ORIGIN_APP, UPDATE_ORIGIN_SYSTEM_OR_SYSTEMUI, or UPDATE_ORIGIN_USER for %s, but received \'%s\'."

    invoke-static {v0, v2, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 2699
    return-void
.end method

.method private static ruleMatches(Landroid/net/Uri;Landroid/service/notification/Condition;Landroid/service/notification/ZenModeConfig$ZenRule;)Z
    .registers 5
    .param p0, "id"    # Landroid/net/Uri;
    .param p1, "condition"    # Landroid/service/notification/Condition;
    .param p2, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 970
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-eqz p2, :cond_9

    iget-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    if-nez v1, :cond_a

    :cond_9
    goto :goto_1e

    .line 971
    :cond_a
    iget-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-virtual {v1, p0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    return v0

    .line 972
    :cond_13
    iget-object v1, p2, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    return v0

    .line 973
    :cond_1c
    const/4 v0, 0x1

    return v0

    .line 970
    :goto_1e
    return v0
.end method

.method private ruleToProtoLocked(ILandroid/service/notification/ZenModeConfig$ZenRule;ZLjava/util/List;)V
    .registers 23
    .param p1, "user"    # I
    .param p2, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p3, "isManualRule"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigsArrayLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/service/notification/ZenModeConfig$ZenRule;",
            "Z",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)V"
        }
    .end annotation

    .line 2386
    .local p4, "events":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    move-object/from16 v0, p2

    iget-object v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_a

    move-object v1, v2

    goto :goto_c

    :cond_a
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    .line 2387
    .local v1, "id":Ljava/lang/String;
    :goto_c
    sget-object v3, Landroid/service/notification/ZenModeConfig;->DEFAULT_RULE_IDS:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 2388
    const-string v1, ""

    .line 2392
    :cond_16
    invoke-virtual/range {p2 .. p2}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual/range {p2 .. p2}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v2

    .line 2393
    .local v2, "pkg":Ljava/lang/String;
    :goto_21
    iget-object v3, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->enabler:Ljava/lang/String;

    if-eqz v3, :cond_27

    .line 2394
    iget-object v2, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->enabler:Ljava/lang/String;

    .line 2397
    :cond_27
    iget v3, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 2398
    .local v3, "ruleType":I
    if-eqz p3, :cond_2f

    .line 2399
    const-string v1, "MANUAL_RULE"

    .line 2400
    const/16 v3, 0x3e7

    .line 2404
    :cond_2f
    const/4 v4, 0x0

    new-array v4, v4, [B

    .line 2405
    .local v4, "policyProto":[B
    iget-object v5, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-eqz v5, :cond_3f

    .line 2406
    iget-object v5, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    invoke-virtual {v5}, Landroid/service/notification/ZenPolicy;->toProto()[B

    move-result-object v4

    move-object/from16 v16, v4

    goto :goto_41

    .line 2405
    :cond_3f
    move-object/from16 v16, v4

    .line 2408
    .end local v4    # "policyProto":[B
    .local v16, "policyProto":[B
    :goto_41
    iget-boolean v6, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    iget v8, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 2414
    move-object/from16 v15, p0

    move/from16 v14, p1

    invoke-direct {v15, v2, v14}, Lcom/android/server/notification/ZenModeHelper;->getPackageUid(Ljava/lang/String;I)I

    move-result v10

    iget v12, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    iget v13, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicyUserModifiedFields:I

    iget v11, v0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffectsUserModifiedFields:I

    .line 2408
    const/16 v4, 0x2764

    const/4 v7, 0x0

    move/from16 v5, p1

    move-object v9, v1

    move/from16 v17, v11

    move-object/from16 v11, v16

    move/from16 v14, v17

    move v15, v3

    invoke-static/range {v4 .. v15}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIZZILjava/lang/String;I[BIIII)Landroid/util/StatsEvent;

    move-result-object v4

    move-object/from16 v5, p4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2421
    return-void
.end method

.method private setAutomaticZenRuleStateLocked(Landroid/service/notification/ZenModeConfig;Ljava/util/List;Landroid/service/notification/Condition;II)V
    .registers 14
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p3, "condition"    # Landroid/service/notification/Condition;
    .param p4, "origin"    # I
    .param p5, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/service/notification/ZenModeConfig;",
            "Ljava/util/List<",
            "Landroid/service/notification/ZenModeConfig$ZenRule;",
            ">;",
            "Landroid/service/notification/Condition;",
            "II)V"
        }
    .end annotation

    .line 941
    .local p2, "rules":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    if-eqz p2, :cond_8

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_38

    .line 943
    :cond_9
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p3, Landroid/service/notification/Condition;->source:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    .line 944
    const/4 p4, 0x3

    .line 947
    :cond_15
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_19
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 948
    .local v7, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iput-object p3, v7, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 949
    invoke-direct {p0, v7}, Lcom/android/server/notification/ZenModeHelper;->updateSnoozing(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    .line 950
    iget-object v2, v7, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    const-string v4, "conditionChanged"

    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 951
    .end local v7    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    goto :goto_19

    .line 952
    :cond_37
    return-void

    .line 941
    :goto_38
    return-void
.end method

.method private setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z
    .registers 24
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "origin"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "triggeringComponent"    # Landroid/content/ComponentName;
    .param p5, "setRingerMode"    # Z
    .param p6, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 1890
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v11

    .line 1892
    .local v11, "identity":J
    const/4 v13, 0x0

    if-eqz v8, :cond_ce

    :try_start_f
    invoke-virtual/range {p1 .. p1}, Landroid/service/notification/ZenModeConfig;->isValid()Z

    move-result v0

    if-nez v0, :cond_19

    move/from16 v15, p6

    goto/16 :goto_d0

    .line 1896
    :cond_19
    iget v0, v8, Landroid/service/notification/ZenModeConfig;->user:I

    iget v1, v7, Lcom/android/server/notification/ZenModeHelper;->mUser:I

    const/4 v14, 0x1

    if-eq v0, v1, :cond_5b

    .line 1898
    iget-object v1, v7, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_23
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_23} :catch_4e
    .catchall {:try_start_f .. :try_end_23} :catchall_49

    .line 1899
    :try_start_23
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    iget v2, v8, Landroid/service/notification/ZenModeConfig;->user:I

    invoke-virtual {v0, v2, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1900
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_58

    .line 1901
    :try_start_2b
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_53

    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setConfigLocked: store config for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Landroid/service/notification/ZenModeConfig;->user:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/lang/SecurityException; {:try_start_2b .. :try_end_48} :catch_4e
    .catchall {:try_start_2b .. :try_end_48} :catchall_49

    goto :goto_53

    .line 1926
    :catchall_49
    move-exception v0

    move/from16 v15, p6

    goto/16 :goto_f8

    .line 1922
    :catch_4e
    move-exception v0

    move/from16 v15, p6

    goto/16 :goto_eb

    .line 1902
    :cond_53
    :goto_53
    nop

    .line 1926
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1902
    return v14

    .line 1900
    :catchall_58
    move-exception v0

    :try_start_59
    monitor-exit v1
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    .end local v11    # "identity":J
    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "config":Landroid/service/notification/ZenModeConfig;
    .end local p2    # "origin":I
    .end local p3    # "reason":Ljava/lang/String;
    .end local p4    # "triggeringComponent":Landroid/content/ComponentName;
    .end local p5    # "setRingerMode":Z
    .end local p6    # "callingUid":I
    :try_start_5a
    throw v0

    .line 1905
    .restart local v11    # "identity":J
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "config":Landroid/service/notification/ZenModeConfig;
    .restart local p2    # "origin":I
    .restart local p3    # "reason":Ljava/lang/String;
    .restart local p4    # "triggeringComponent":Landroid/content/ComponentName;
    .restart local p5    # "setRingerMode":Z
    .restart local p6    # "callingUid":I
    :cond_5b
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mConditions:Lcom/android/server/notification/ZenModeConditions;

    const/4 v1, 0x0

    invoke-virtual {v0, v8, v1, v13}, Lcom/android/server/notification/ZenModeConditions;->evaluateConfig(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;Z)V

    .line 1907
    iget-object v1, v7, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_64
    .catch Ljava/lang/SecurityException; {:try_start_5a .. :try_end_64} :catch_4e
    .catchall {:try_start_5a .. :try_end_64} :catchall_49

    .line 1908
    :try_start_64
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    iget v2, v8, Landroid/service/notification/ZenModeConfig;->user:I

    invoke-virtual {v0, v2, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1909
    monitor-exit v1
    :try_end_6c
    .catchall {:try_start_64 .. :try_end_6c} :catchall_c7

    .line 1910
    :try_start_6c
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_8c

    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setConfigLocked reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v0, v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1911
    :cond_8c
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;
    :try_end_8e
    .catch Ljava/lang/SecurityException; {:try_start_6c .. :try_end_8e} :catch_4e
    .catchall {:try_start_6c .. :try_end_8e} :catchall_49

    move/from16 v15, p6

    :try_start_90
    invoke-static {v9, v10, v0, v8, v15}, Lcom/android/server/notification/ZenLog;->traceConfig(Ljava/lang/String;Landroid/content/ComponentName;Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig;I)V

    .line 1914
    invoke-static/range {p1 .. p1}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy(Landroid/service/notification/ZenModeConfig;)Landroid/app/NotificationManager$Policy;

    move-result-object v0

    .line 1915
    .local v0, "newPolicy":Landroid/app/NotificationManager$Policy;
    iget-object v1, v7, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-static {v1}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy(Landroid/service/notification/ZenModeConfig;)Landroid/app/NotificationManager$Policy;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v14

    move/from16 v16, v1

    .line 1916
    .local v16, "policyChanged":Z
    if-eqz v16, :cond_ae

    .line 1917
    invoke-direct {v7, v0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnPolicyChanged(Landroid/app/NotificationManager$Policy;)V

    goto :goto_ae

    .line 1926
    .end local v0    # "newPolicy":Landroid/app/NotificationManager$Policy;
    .end local v16    # "policyChanged":Z
    :catchall_aa
    move-exception v0

    goto :goto_f8

    .line 1922
    :catch_ac
    move-exception v0

    goto :goto_eb

    .line 1919
    .restart local v0    # "newPolicy":Landroid/app/NotificationManager$Policy;
    .restart local v16    # "policyChanged":Z
    :cond_ae
    :goto_ae
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/ZenModeHelper;->updateConfigAndZenModeLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;ZI)V

    .line 1920
    iget-object v1, v7, Lcom/android/server/notification/ZenModeHelper;->mConditions:Lcom/android/server/notification/ZenModeConditions;

    invoke-virtual {v1, v8, v10, v14}, Lcom/android/server/notification/ZenModeConditions;->evaluateConfig(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;Z)V
    :try_end_c2
    .catch Ljava/lang/SecurityException; {:try_start_90 .. :try_end_c2} :catch_ac
    .catchall {:try_start_90 .. :try_end_c2} :catchall_aa

    .line 1921
    nop

    .line 1926
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1921
    return v14

    .line 1909
    .end local v0    # "newPolicy":Landroid/app/NotificationManager$Policy;
    .end local v16    # "policyChanged":Z
    :catchall_c7
    move-exception v0

    move/from16 v15, p6

    :goto_ca
    :try_start_ca
    monitor-exit v1
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_cc

    .end local v11    # "identity":J
    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "config":Landroid/service/notification/ZenModeConfig;
    .end local p2    # "origin":I
    .end local p3    # "reason":Ljava/lang/String;
    .end local p4    # "triggeringComponent":Landroid/content/ComponentName;
    .end local p5    # "setRingerMode":Z
    .end local p6    # "callingUid":I
    :try_start_cb
    throw v0

    .restart local v11    # "identity":J
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "config":Landroid/service/notification/ZenModeConfig;
    .restart local p2    # "origin":I
    .restart local p3    # "reason":Ljava/lang/String;
    .restart local p4    # "triggeringComponent":Landroid/content/ComponentName;
    .restart local p5    # "setRingerMode":Z
    .restart local p6    # "callingUid":I
    :catchall_cc
    move-exception v0

    goto :goto_ca

    .line 1892
    :cond_ce
    move/from16 v15, p6

    .line 1893
    :goto_d0
    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid config in setConfigLocked; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e6
    .catch Ljava/lang/SecurityException; {:try_start_cb .. :try_end_e6} :catch_ac
    .catchall {:try_start_cb .. :try_end_e6} :catchall_aa

    .line 1894
    nop

    .line 1926
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1894
    return v13

    .line 1922
    :goto_eb
    nop

    .line 1923
    .local v0, "e":Ljava/lang/SecurityException;
    :try_start_ec
    const-string v1, "ZenModeHelper"

    const-string v2, "Invalid rule in config"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f3
    .catchall {:try_start_ec .. :try_end_f3} :catchall_aa

    .line 1924
    nop

    .line 1926
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1924
    return v13

    .line 1926
    .end local v0    # "e":Ljava/lang/SecurityException;
    :goto_f8
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1927
    throw v0
.end method

.method private setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z
    .registers 13
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "triggeringComponent"    # Landroid/content/ComponentName;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 1875
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p3

    move-object v3, p4

    move-object v4, p2

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    move-result v0

    return v0
.end method

.method private setManualZenMode(ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 24
    .param p1, "zenMode"    # I
    .param p2, "conditionId"    # Landroid/net/Uri;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "caller"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "setRingerMode"    # Z
    .param p7, "callingUid"    # I

    .line 1531
    move-object/from16 v8, p0

    move/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, p3

    move-object/from16 v12, p5

    iget-object v13, v8, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v13

    .line 1532
    :try_start_d
    iget-object v0, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v0, :cond_1a

    monitor-exit v13

    return-void

    .line 1579
    :catchall_13
    move-exception v0

    move-object/from16 v14, p4

    :goto_16
    move/from16 v15, p6

    goto/16 :goto_11a

    .line 1533
    :cond_1a
    invoke-static/range {p1 .. p1}, Landroid/provider/Settings$Global;->isValidZenMode(I)Z

    move-result v0

    if-nez v0, :cond_22

    monitor-exit v13

    return-void

    .line 1534
    :cond_22
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_63

    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setManualZenMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Landroid/provider/Settings$Global;->zenModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " conditionId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_47
    .catchall {:try_start_d .. :try_end_47} :catchall_13

    move-object/from16 v14, p4

    :try_start_49
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " setRingerMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_51
    .catchall {:try_start_49 .. :try_end_51} :catchall_61

    move/from16 v15, p6

    :try_start_53
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_67

    .line 1579
    :catchall_5e
    move-exception v0

    goto/16 :goto_11a

    :catchall_61
    move-exception v0

    goto :goto_16

    .line 1534
    :cond_63
    move-object/from16 v14, p4

    move/from16 v15, p6

    .line 1537
    :goto_67
    iget-object v0, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v0

    .line 1538
    .local v0, "newConfig":Landroid/service/notification/ZenModeConfig;
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v1

    if-eqz v1, :cond_ca

    .line 1539
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iput-object v12, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->enabler:Ljava/lang/String;

    .line 1540
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    if-eqz v10, :cond_7d

    move-object v3, v10

    goto :goto_7f

    :cond_7d
    sget-object v3, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    :goto_7f
    iput-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    .line 1541
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    const-string v3, "android"

    iput-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 1542
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iput v9, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1543
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    new-instance v3, Landroid/service/notification/Condition;

    iget-object v4, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iget-object v4, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    const-string v5, ""

    .line 1544
    if-nez v9, :cond_99

    const/4 v7, 0x0

    goto :goto_9a

    :cond_99
    const/4 v7, 0x1

    .line 1545
    :goto_9a
    const/4 v6, 0x3

    if-ne v11, v6, :cond_9f

    const/4 v2, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v2, 0x0

    :goto_a0
    invoke-direct {v3, v4, v5, v7, v2}, Landroid/service/notification/Condition;-><init>(Landroid/net/Uri;Ljava/lang/String;II)V

    iput-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 1546
    if-nez v9, :cond_109

    if-eq v11, v6, :cond_109

    .line 1549
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1550
    .local v2, "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v2}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v3

    if-eqz v3, :cond_c8

    .line 1551
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 1553
    .end local v2    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_c8
    goto :goto_b3

    :cond_c9
    goto :goto_109

    .line 1556
    :cond_ca
    if-nez v9, :cond_f0

    .line 1557
    const/4 v1, 0x0

    iput-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1560
    iget-object v1, v0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ef

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1561
    .restart local v2    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v2}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v3

    if-eqz v3, :cond_ee

    .line 1562
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 1564
    .end local v2    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_ee
    goto :goto_d9

    :cond_ef
    goto :goto_109

    .line 1567
    :cond_f0
    new-instance v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-direct {v1}, Landroid/service/notification/ZenModeConfig$ZenRule;-><init>()V

    .line 1568
    .local v1, "newRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1569
    iput v9, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1570
    iput-object v10, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    .line 1571
    iput-object v12, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->enabler:Ljava/lang/String;

    .line 1572
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_107

    .line 1573
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->allowManualInvocation:Z

    .line 1575
    :cond_107
    iput-object v1, v0, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1578
    .end local v1    # "newRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_109
    :goto_109
    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v1 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    .line 1579
    monitor-exit v13

    .line 1580
    return-void

    .line 1579
    .end local v0    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :goto_11a
    monitor-exit v13
    :try_end_11b
    .catchall {:try_start_53 .. :try_end_11b} :catchall_5e

    throw v0
.end method

.method private setPreviousRingerModeSetting(Ljava/lang/Integer;)V
    .registers 5
    .param p1, "previousRingerLevel"    # Ljava/lang/Integer;

    .line 1994
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 1995
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1996
    if-nez p1, :cond_a

    const/4 v1, 0x0

    goto :goto_12

    :cond_a
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 1994
    :goto_12
    const-string/jumbo v2, "zen_mode_ringer_level"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1997
    return-void
.end method

.method private showZenUpgradeNotification(I)V
    .registers 10
    .param p1, "zen"    # I

    .line 2599
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.watch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    .line 2601
    .local v0, "isWatch":Z
    iget-boolean v1, p0, Lcom/android/server/notification/ZenModeHelper;->mIsSystemServicesReady:Z

    const-string/jumbo v2, "show_zen_upgrade_notification"

    const/4 v3, 0x0

    if-eqz v1, :cond_36

    if-eqz p1, :cond_36

    if-nez v0, :cond_36

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2604
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    nop

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2606
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v4, "zen_settings_updated"

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v4, 0x1

    if-eq v1, v4, :cond_36

    goto :goto_37

    :cond_36
    move v4, v3

    :goto_37
    move v1, v4

    .line 2609
    .local v1, "showNotification":Z
    if-eqz v0, :cond_43

    .line 2610
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2, v3}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2614
    :cond_43
    if-eqz v1, :cond_5b

    .line 2615
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mNotificationManager:Landroid/app/NotificationManager;

    .line 2616
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->createZenUpgradeNotification()Landroid/app/Notification;

    move-result-object v5

    .line 2615
    const-string v6, "ZenModeHelper"

    const/16 v7, 0x30

    invoke-virtual {v4, v6, v7, v5}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 2617
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2, v3}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 2620
    :cond_5b
    return-void
.end method

.method private updateAndApplyConsolidatedPolicyAndDeviceEffects(ILjava/lang/String;)V
    .registers 9
    .param p1, "origin"    # I
    .param p2, "reason"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 2094
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2095
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_c

    monitor-exit v0

    return-void

    .line 2141
    :catchall_9
    move-exception v1

    goto/16 :goto_a0

    .line 2096
    :cond_c
    new-instance v1, Landroid/service/notification/ZenPolicy;

    invoke-direct {v1}, Landroid/service/notification/ZenPolicy;-><init>()V

    .line 2097
    .local v1, "policy":Landroid/service/notification/ZenPolicy;
    new-instance v2, Landroid/service/notification/ZenDeviceEffects$Builder;

    invoke-direct {v2}, Landroid/service/notification/ZenDeviceEffects$Builder;-><init>()V

    .line 2098
    .local v2, "deviceEffectsBuilder":Landroid/service/notification/ZenDeviceEffects$Builder;
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig;->isManualActive()Z

    move-result v3

    if-eqz v3, :cond_35

    .line 2099
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    const/4 v4, 0x1

    invoke-direct {p0, v1, v3, v4}, Lcom/android/server/notification/ZenModeHelper;->applyCustomPolicy(Landroid/service/notification/ZenPolicy;Landroid/service/notification/ZenModeConfig$ZenRule;Z)V

    .line 2100
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v3

    if-eqz v3, :cond_35

    .line 2101
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    invoke-virtual {v2, v3}, Landroid/service/notification/ZenDeviceEffects$Builder;->add(Landroid/service/notification/ZenDeviceEffects;)Landroid/service/notification/ZenDeviceEffects$Builder;

    .line 2105
    :cond_35
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_41
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 2106
    .local v4, "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v4}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v5

    if-eqz v5, :cond_6c

    .line 2110
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v5

    if-eqz v5, :cond_5d

    iget v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    if-eqz v5, :cond_61

    .line 2111
    :cond_5d
    const/4 v5, 0x0

    invoke-direct {p0, v1, v4, v5}, Lcom/android/server/notification/ZenModeHelper;->applyCustomPolicy(Landroid/service/notification/ZenPolicy;Landroid/service/notification/ZenModeConfig$ZenRule;Z)V

    .line 2113
    :cond_61
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v5

    if-eqz v5, :cond_6c

    .line 2114
    iget-object v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    invoke-virtual {v2, v5}, Landroid/service/notification/ZenDeviceEffects$Builder;->add(Landroid/service/notification/ZenDeviceEffects;)Landroid/service/notification/ZenDeviceEffects$Builder;

    .line 2117
    .end local v4    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_6c
    goto :goto_41

    .line 2127
    :cond_6d
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v3, v1}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy(Landroid/service/notification/ZenPolicy;)Landroid/app/NotificationManager$Policy;

    move-result-object v3

    .line 2128
    .local v3, "newPolicy":Landroid/app/NotificationManager$Policy;
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_85

    .line 2129
    iput-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    .line 2130
    invoke-direct {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnConsolidatedPolicyChanged(Landroid/app/NotificationManager$Policy;)V

    .line 2131
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-static {v4, p2}, Lcom/android/server/notification/ZenLog;->traceSetConsolidatedZenPolicy(Landroid/app/NotificationManager$Policy;Ljava/lang/String;)V

    .line 2134
    :cond_85
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v4

    if-eqz v4, :cond_9e

    .line 2135
    invoke-virtual {v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->build()Landroid/service/notification/ZenDeviceEffects;

    move-result-object v4

    .line 2136
    .local v4, "deviceEffects":Landroid/service/notification/ZenDeviceEffects;
    iget-object v5, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    invoke-virtual {v4, v5}, Landroid/service/notification/ZenDeviceEffects;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9e

    .line 2137
    iput-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 2138
    iget-object v5, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-static {v5, p1}, Lcom/android/server/notification/ZenModeHelper$H;->-$$Nest$mpostApplyDeviceEffects(Lcom/android/server/notification/ZenModeHelper$H;I)V

    .line 2141
    .end local v1    # "policy":Landroid/service/notification/ZenPolicy;
    .end local v2    # "deviceEffectsBuilder":Landroid/service/notification/ZenDeviceEffects$Builder;
    .end local v3    # "newPolicy":Landroid/app/NotificationManager$Policy;
    .end local v4    # "deviceEffects":Landroid/service/notification/ZenDeviceEffects;
    :cond_9e
    monitor-exit v0

    .line 2142
    return-void

    .line 2141
    :goto_a0
    monitor-exit v0
    :try_end_a1
    .catchall {:try_start_3 .. :try_end_a1} :catchall_9

    throw v1
.end method

.method private updateConfigAndZenModeLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;ZI)V
    .registers 15
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "origin"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "setRingerMode"    # Z
    .param p5, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 1937
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v1, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->LOG_DND_STATE_EVENTS:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    invoke-interface {v0, v1}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->isEnabled(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)Z

    move-result v0

    .line 1940
    .local v0, "logZenModeEvents":Z
    new-instance v1, Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;

    iget v2, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;-><init>(ILandroid/service/notification/ZenModeConfig;Landroid/app/NotificationManager$Policy;)V

    .line 1942
    .local v1, "prevInfo":Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {p1, v2}, Landroid/service/notification/ZenModeConfig;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_80

    .line 1944
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_78

    const/4 v2, 0x1

    if-eq p2, v2, :cond_78

    .line 1945
    iget-object v2, p1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_78

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1946
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v4, v4, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v5, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1947
    .local v4, "original":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v4, :cond_77

    .line 1948
    iget-boolean v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    iget-boolean v6, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    if-eq v5, v6, :cond_5d

    .line 1949
    nop

    .line 1950
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Landroid/service/notification/ZenModeConfig;->user:I

    iget-object v7, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    iget-boolean v8, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1949
    invoke-virtual {p0, v5, v6, v7, v8}, Lcom/android/server/notification/ZenModeHelper;->scheduleEnabledBroadcast(Ljava/lang/String;ILjava/lang/String;Z)V

    .line 1952
    :cond_5d
    invoke-virtual {v4}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v5

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v6

    if-eq v5, v6, :cond_77

    .line 1953
    nop

    .line 1954
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Landroid/service/notification/ZenModeConfig;->user:I

    iget-object v7, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->isAutomaticActive()Z

    move-result v8

    .line 1953
    invoke-virtual {p0, v5, v6, v7, v8}, Lcom/android/server/notification/ZenModeHelper;->scheduleActivationBroadcast(Ljava/lang/String;ILjava/lang/String;Z)V

    .line 1957
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v4    # "original":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_77
    goto :goto_2e

    .line 1960
    :cond_78
    iput-object p1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    .line 1961
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnConfigChanged()V

    .line 1962
    invoke-direct {p0, p2, p3}, Lcom/android/server/notification/ZenModeHelper;->updateAndApplyConsolidatedPolicyAndDeviceEffects(ILjava/lang/String;)V

    .line 1964
    :cond_80
    invoke-virtual {p1}, Landroid/service/notification/ZenModeConfig;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1965
    .local v2, "val":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string/jumbo v4, "zen_mode_config_etag"

    invoke-static {v3, v4, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1966
    invoke-virtual {p0, p2, p3, p4}, Lcom/android/server/notification/ZenModeHelper;->evaluateZenModeLocked(ILjava/lang/String;Z)V

    .line 1968
    if-eqz v0, :cond_a9

    .line 1969
    new-instance v3, Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;

    iget v4, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    iget-object v5, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v6, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-direct {v3, v4, v5, v6}, Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;-><init>(ILandroid/service/notification/ZenModeConfig;Landroid/app/NotificationManager$Policy;)V

    .line 1971
    .local v3, "newInfo":Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mZenModeEventLogger:Lcom/android/server/notification/ZenModeEventLogger;

    invoke-virtual {v4, v1, v3, p5, p2}, Lcom/android/server/notification/ZenModeEventLogger;->maybeLogZenChange(Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;II)V

    .line 1974
    .end local v3    # "newInfo":Lcom/android/server/notification/ZenModeEventLogger$ZenModeInfo;
    :cond_a9
    return-void
.end method

.method private updateDefaultAutomaticRulePolicies()V
    .registers 6

    .line 2177
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 2179
    return-void

    .line 2181
    :cond_7
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    .line 2182
    .local v0, "defaultPolicy":Landroid/service/notification/ZenPolicy;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 2183
    .local v2, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    sget-object v3, Landroid/service/notification/ZenModeConfig;->DEFAULT_RULE_IDS:Ljava/util/List;

    iget-object v4, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    iget-object v3, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-nez v3, :cond_39

    .line 2184
    invoke-virtual {v0}, Landroid/service/notification/ZenPolicy;->copy()Landroid/service/notification/ZenPolicy;

    move-result-object v3

    iput-object v3, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 2186
    .end local v2    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_39
    goto :goto_19

    .line 2187
    :cond_3a
    return-void
.end method

.method private updateDefaultConfigAutomaticRules()V
    .registers 5

    .line 2160
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v0, v0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 2161
    .local v1, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    const-string v3, "EVENTS_DEFAULT_RULE"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 2162
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 2163
    const v3, 0x1040a7d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    goto :goto_4b

    .line 2164
    :cond_32
    const-string v2, "EVERY_NIGHT_DEFAULT_RULE"

    iget-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 2165
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 2166
    const v3, 0x1040a7e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 2168
    :cond_4b
    :goto_4b
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 2169
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Landroid/service/notification/SystemZenRules;->updateTriggerDescription(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    .line 2171
    .end local v1    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_5c
    goto :goto_c

    .line 2172
    :cond_5d
    return-void
.end method

.method private updatePolicy(Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/service/notification/ZenPolicy;ZZ)Z
    .registers 10
    .param p1, "zenRule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p2, "newPolicy"    # Landroid/service/notification/ZenPolicy;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "updateBitmask"    # Z
    .param p4, "isNew"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .line 1295
    const/4 v0, 0x1

    if-nez p2, :cond_1b

    .line 1296
    if-eqz p4, :cond_19

    .line 1298
    nop

    .line 1299
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    :goto_e
    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v1

    goto :goto_16

    :cond_13
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    goto :goto_e

    :goto_16
    iput-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1300
    return v0

    .line 1303
    :cond_19
    const/4 v0, 0x0

    return v0

    .line 1308
    :cond_1b
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-eqz v1, :cond_22

    .line 1309
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    goto :goto_32

    .line 1310
    :cond_22
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v1

    if-eqz v1, :cond_2f

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    :goto_2a
    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v1

    goto :goto_32

    :cond_2f
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    goto :goto_2a

    :goto_32
    nop

    .line 1321
    .local v1, "oldPolicy":Landroid/service/notification/ZenPolicy;
    invoke-virtual {v1, p2}, Landroid/service/notification/ZenPolicy;->overwrittenWith(Landroid/service/notification/ZenPolicy;)Landroid/service/notification/ZenPolicy;

    move-result-object p2

    .line 1322
    iput-object p2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1324
    if-eqz p3, :cond_10e

    .line 1325
    iget v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicyUserModifiedFields:I

    .line 1326
    .local v2, "userModifiedFields":I
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityMessageSenders()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityMessageSenders()I

    move-result v4

    if-eq v3, v4, :cond_49

    .line 1327
    or-int/lit8 v2, v2, 0x1

    .line 1329
    :cond_49
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCallSenders()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCallSenders()I

    move-result v4

    if-eq v3, v4, :cond_55

    .line 1330
    or-int/lit8 v2, v2, 0x2

    .line 1332
    :cond_55
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityConversationSenders()I

    move-result v3

    .line 1333
    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityConversationSenders()I

    move-result v4

    if-eq v3, v4, :cond_61

    .line 1334
    or-int/lit8 v2, v2, 0x4

    .line 1336
    :cond_61
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityChannelsAllowed()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityChannelsAllowed()I

    move-result v4

    if-eq v3, v4, :cond_6d

    .line 1337
    or-int/lit8 v2, v2, 0x8

    .line 1339
    :cond_6d
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryReminders()I

    move-result v3

    .line 1340
    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryReminders()I

    move-result v4

    if-eq v3, v4, :cond_79

    .line 1341
    or-int/lit8 v2, v2, 0x10

    .line 1343
    :cond_79
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryEvents()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryEvents()I

    move-result v4

    if-eq v3, v4, :cond_85

    .line 1344
    or-int/lit8 v2, v2, 0x20

    .line 1346
    :cond_85
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryRepeatCallers()I

    move-result v3

    .line 1347
    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryRepeatCallers()I

    move-result v4

    if-eq v3, v4, :cond_91

    .line 1348
    or-int/lit8 v2, v2, 0x40

    .line 1350
    :cond_91
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryAlarms()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryAlarms()I

    move-result v4

    if-eq v3, v4, :cond_9d

    .line 1351
    or-int/lit16 v2, v2, 0x80

    .line 1353
    :cond_9d
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryMedia()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategoryMedia()I

    move-result v4

    if-eq v3, v4, :cond_a9

    .line 1354
    or-int/lit16 v2, v2, 0x100

    .line 1356
    :cond_a9
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getPriorityCategorySystem()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getPriorityCategorySystem()I

    move-result v4

    if-eq v3, v4, :cond_b5

    .line 1357
    or-int/lit16 v2, v2, 0x200

    .line 1360
    :cond_b5
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectFullScreenIntent()I

    move-result v3

    .line 1361
    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectFullScreenIntent()I

    move-result v4

    if-eq v3, v4, :cond_c1

    .line 1362
    or-int/lit16 v2, v2, 0x400

    .line 1364
    :cond_c1
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectLights()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectLights()I

    move-result v4

    if-eq v3, v4, :cond_cd

    .line 1365
    or-int/lit16 v2, v2, 0x800

    .line 1367
    :cond_cd
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectPeek()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectPeek()I

    move-result v4

    if-eq v3, v4, :cond_d9

    .line 1368
    or-int/lit16 v2, v2, 0x1000

    .line 1370
    :cond_d9
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectStatusBar()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectStatusBar()I

    move-result v4

    if-eq v3, v4, :cond_e5

    .line 1371
    or-int/lit16 v2, v2, 0x2000

    .line 1373
    :cond_e5
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectBadge()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectBadge()I

    move-result v4

    if-eq v3, v4, :cond_f1

    .line 1374
    or-int/lit16 v2, v2, 0x4000

    .line 1376
    :cond_f1
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectAmbient()I

    move-result v3

    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectAmbient()I

    move-result v4

    if-eq v3, v4, :cond_ff

    .line 1377
    const v3, 0x8000

    or-int/2addr v2, v3

    .line 1379
    :cond_ff
    invoke-virtual {v1}, Landroid/service/notification/ZenPolicy;->getVisualEffectNotificationList()I

    move-result v3

    .line 1380
    invoke-virtual {p2}, Landroid/service/notification/ZenPolicy;->getVisualEffectNotificationList()I

    move-result v4

    if-eq v3, v4, :cond_10c

    .line 1381
    const/high16 v3, 0x10000

    or-int/2addr v2, v3

    .line 1383
    :cond_10c
    iput v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicyUserModifiedFields:I

    .line 1386
    .end local v2    # "userModifiedFields":I
    :cond_10e
    invoke-virtual {p2, v1}, Landroid/service/notification/ZenPolicy;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v0, v2

    return v0
.end method

.method private updateRingerAndAudio(Z)V
    .registers 3
    .param p1, "shouldApplyToRinger"    # Z

    .line 2023
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    if-eqz v0, :cond_9

    .line 2024
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    invoke-virtual {v0}, Landroid/media/AudioManagerInternal;->updateRingerModeAffectedStreamsInternal()V

    .line 2026
    :cond_9
    if-eqz p1, :cond_e

    .line 2027
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->applyZenToRingerMode()V

    .line 2029
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions()V

    .line 2030
    return-void
.end method

.method private updateSnoozing(Landroid/service/notification/ZenModeConfig$ZenRule;)Z
    .registers 4
    .param p1, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 977
    const/4 v0, 0x0

    if-eqz p1, :cond_2d

    iget-boolean v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    if-eqz v1, :cond_2d

    invoke-virtual {p1}, Landroid/service/notification/ZenModeConfig$ZenRule;->isTrueOrUnknown()Z

    move-result v1

    if-nez v1, :cond_2d

    .line 978
    iput-boolean v0, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 979
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Snoozing reset for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ZenModeHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    :cond_2b
    const/4 v0, 0x1

    return v0

    .line 982
    :cond_2d
    return v0
.end method

.method private static updateZenDeviceEffects(Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/service/notification/ZenDeviceEffects;ZZ)Z
    .registers 8
    .param p0, "zenRule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p1, "newEffects"    # Landroid/service/notification/ZenDeviceEffects;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "isFromApp"    # Z
    .param p3, "updateBitmask"    # Z

    .line 1404
    if-nez p1, :cond_4

    .line 1405
    const/4 v0, 0x0

    return v0

    .line 1408
    :cond_4
    iget-object v0, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    if-eqz v0, :cond_b

    .line 1409
    iget-object v0, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    goto :goto_14

    .line 1410
    :cond_b
    new-instance v0, Landroid/service/notification/ZenDeviceEffects$Builder;

    invoke-direct {v0}, Landroid/service/notification/ZenDeviceEffects$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects$Builder;->build()Landroid/service/notification/ZenDeviceEffects;

    move-result-object v0

    :goto_14
    nop

    .line 1412
    .local v0, "oldEffects":Landroid/service/notification/ZenDeviceEffects;
    if-eqz p2, :cond_58

    .line 1414
    new-instance v1, Landroid/service/notification/ZenDeviceEffects$Builder;

    invoke-direct {v1, p1}, Landroid/service/notification/ZenDeviceEffects$Builder;-><init>(Landroid/service/notification/ZenDeviceEffects;)V

    .line 1415
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableAutoBrightness()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldDisableAutoBrightness(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1416
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTapToWake()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldDisableTapToWake(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1417
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTiltToWake()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldDisableTiltToWake(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1418
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTouch()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldDisableTouch(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1419
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldMinimizeRadioUsage()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldMinimizeRadioUsage(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1420
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldMaximizeDoze()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setShouldMaximizeDoze(Z)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1421
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->getExtraEffects()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/service/notification/ZenDeviceEffects$Builder;->setExtraEffects(Ljava/util/Set;)Landroid/service/notification/ZenDeviceEffects$Builder;

    move-result-object v1

    .line 1422
    invoke-virtual {v1}, Landroid/service/notification/ZenDeviceEffects$Builder;->build()Landroid/service/notification/ZenDeviceEffects;

    move-result-object p1

    .line 1425
    :cond_58
    iput-object p1, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 1427
    if-eqz p3, :cond_e8

    .line 1428
    iget v1, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffectsUserModifiedFields:I

    .line 1429
    .local v1, "userModifiedFields":I
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisplayGrayscale()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDisplayGrayscale()Z

    move-result v3

    if-eq v2, v3, :cond_6a

    .line 1430
    or-int/lit8 v1, v1, 0x1

    .line 1432
    :cond_6a
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldSuppressAmbientDisplay()Z

    move-result v2

    .line 1433
    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldSuppressAmbientDisplay()Z

    move-result v3

    if-eq v2, v3, :cond_76

    .line 1434
    or-int/lit8 v1, v1, 0x2

    .line 1436
    :cond_76
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDimWallpaper()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDimWallpaper()Z

    move-result v3

    if-eq v2, v3, :cond_82

    .line 1437
    or-int/lit8 v1, v1, 0x4

    .line 1439
    :cond_82
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldUseNightMode()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldUseNightMode()Z

    move-result v3

    if-eq v2, v3, :cond_8e

    .line 1440
    or-int/lit8 v1, v1, 0x8

    .line 1442
    :cond_8e
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableAutoBrightness()Z

    move-result v2

    .line 1443
    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableAutoBrightness()Z

    move-result v3

    if-eq v2, v3, :cond_9a

    .line 1444
    or-int/lit8 v1, v1, 0x10

    .line 1446
    :cond_9a
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTapToWake()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTapToWake()Z

    move-result v3

    if-eq v2, v3, :cond_a6

    .line 1447
    or-int/lit8 v1, v1, 0x20

    .line 1449
    :cond_a6
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTiltToWake()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTiltToWake()Z

    move-result v3

    if-eq v2, v3, :cond_b2

    .line 1450
    or-int/lit8 v1, v1, 0x40

    .line 1452
    :cond_b2
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTouch()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldDisableTouch()Z

    move-result v3

    if-eq v2, v3, :cond_be

    .line 1453
    or-int/lit16 v1, v1, 0x80

    .line 1455
    :cond_be
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldMinimizeRadioUsage()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldMinimizeRadioUsage()Z

    move-result v3

    if-eq v2, v3, :cond_ca

    .line 1456
    or-int/lit16 v1, v1, 0x100

    .line 1458
    :cond_ca
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->shouldMaximizeDoze()Z

    move-result v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->shouldMaximizeDoze()Z

    move-result v3

    if-eq v2, v3, :cond_d6

    .line 1459
    or-int/lit16 v1, v1, 0x200

    .line 1461
    :cond_d6
    invoke-virtual {v0}, Landroid/service/notification/ZenDeviceEffects;->getExtraEffects()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {p1}, Landroid/service/notification/ZenDeviceEffects;->getExtraEffects()Ljava/util/Set;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e6

    .line 1462
    or-int/lit16 v1, v1, 0x400

    .line 1464
    :cond_e6
    iput v1, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffectsUserModifiedFields:I

    .line 1467
    .end local v1    # "userModifiedFields":I
    :cond_e8
    invoke-virtual {p1, v0}, Landroid/service/notification/ZenDeviceEffects;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private zenRuleToAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Landroid/app/AutomaticZenRule;
    .registers 13
    .param p1, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1472
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 1473
    new-instance v0, Landroid/app/AutomaticZenRule$Builder;

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    iget-object v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/app/AutomaticZenRule$Builder;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-boolean v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->allowManualInvocation:Z

    .line 1474
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setManualInvocationAllowed(Z)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 1475
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setPackage(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-wide v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    .line 1476
    invoke-virtual {v0, v1, v2}, Landroid/app/AutomaticZenRule$Builder;->setCreationTime(J)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    iget-object v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->iconResName:Ljava/lang/String;

    .line 1477
    invoke-direct {p0, v1, v2}, Lcom/android/server/notification/ZenModeHelper;->drawableResNameToResId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setIconResId(I)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 1478
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setType(I)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1479
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setZenPolicy(Landroid/service/notification/ZenPolicy;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 1480
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setDeviceEffects(Landroid/service/notification/ZenDeviceEffects;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-boolean v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    .line 1481
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setEnabled(Z)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1483
    invoke-static {v1}, Landroid/app/NotificationManager;->zenModeToInterruptionFilter(I)I

    move-result v1

    .line 1482
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setInterruptionFilter(I)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    .line 1484
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setOwner(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    .line 1485
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setConfigurationActivity(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 1486
    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule$Builder;->setTriggerDescription(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;

    move-result-object v0

    .line 1487
    invoke-virtual {v0}, Landroid/app/AutomaticZenRule$Builder;->build()Landroid/app/AutomaticZenRule;

    move-result-object v0

    .local v0, "azr":Landroid/app/AutomaticZenRule;
    goto :goto_85

    .line 1489
    .end local v0    # "azr":Landroid/app/AutomaticZenRule;
    :cond_66
    new-instance v0, Landroid/app/AutomaticZenRule;

    iget-object v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    iget-object v3, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    iget-object v4, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    iget-object v5, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    iget-object v6, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    iget v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 1492
    invoke-static {v1}, Landroid/app/NotificationManager;->zenModeToInterruptionFilter(I)I

    move-result v7

    iget-boolean v8, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    iget-wide v9, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Landroid/app/AutomaticZenRule;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Landroid/content/ComponentName;Landroid/net/Uri;Landroid/service/notification/ZenPolicy;IZJ)V

    .line 1494
    .restart local v0    # "azr":Landroid/app/AutomaticZenRule;
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule;->setPackageName(Ljava/lang/String;)V

    .line 1496
    :goto_85
    return-object v0
.end method

.method private static zenSeverity(I)I
    .registers 2
    .param p0, "zen"    # I

    .line 2343
    packed-switch p0, :pswitch_data_c

    .line 2347
    const/4 v0, 0x0

    return v0

    .line 2345
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 2346
    :pswitch_7
    const/4 v0, 0x3

    return v0

    .line 2344
    :pswitch_9
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public addAutomaticZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;ILjava/lang/String;I)Ljava/lang/String;
    .registers 16
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "automaticZenRule"    # Landroid/app/AutomaticZenRule;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "callingUid"    # I

    .line 456
    const-string v0, "addAutomaticZenRule"

    invoke-static {v0, p3}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 457
    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61

    .line 458
    invoke-virtual {p2}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/notification/ZenModeHelper;->getServiceInfo(Landroid/content/ComponentName;)Landroid/content/pm/ServiceInfo;

    move-result-object v0

    .line 459
    .local v0, "component":Landroid/content/pm/PackageItemInfo;
    if-nez v0, :cond_1f

    .line 460
    invoke-virtual {p2}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->getActivityInfo(Landroid/content/ComponentName;)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    .line 462
    :cond_1f
    if-eqz v0, :cond_59

    .line 465
    const/4 v1, -0x1

    .line 466
    .local v1, "ruleInstanceLimit":I
    iget-object v2, v0, Landroid/content/pm/PackageItemInfo;->metaData:Landroid/os/Bundle;

    if-eqz v2, :cond_2f

    .line 467
    iget-object v2, v0, Landroid/content/pm/PackageItemInfo;->metaData:Landroid/os/Bundle;

    const-string v3, "android.service.zen.automatic.ruleInstanceLimit"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 470
    :cond_2f
    invoke-virtual {p2}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/server/notification/ZenModeHelper;->getCurrentInstanceCount(Landroid/content/ComponentName;)I

    move-result v2

    .line 471
    invoke-virtual {p2}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->getCurrentInstanceCount(Landroid/content/ComponentName;)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    .line 473
    .local v2, "newRuleInstanceCount":I
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->getPackageRuleCount(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 474
    .local v3, "newPackageRuleCount":I
    const/16 v4, 0x64

    if-gt v3, v4, :cond_51

    if-lez v1, :cond_50

    if-lt v1, v2, :cond_51

    :cond_50
    goto :goto_61

    .line 476
    :cond_51
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Rule instance limit exceeded"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 463
    .end local v1    # "ruleInstanceLimit":I
    .end local v2    # "newRuleInstanceCount":I
    .end local v3    # "newPackageRuleCount":I
    :cond_59
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Lacking enabled CPS or config activity"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 481
    .end local v0    # "component":Landroid/content/pm/PackageItemInfo;
    :cond_61
    :goto_61
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 482
    :try_start_64
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-eqz v1, :cond_ca

    .line 485
    sget-boolean v1, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v1, :cond_8d

    .line 486
    const-string v1, "ZenModeHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addAutomaticZenRule rule= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8d

    .line 500
    :catchall_8b
    move-exception v1

    goto :goto_d2

    .line 488
    :cond_8d
    :goto_8d
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 489
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    new-instance v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-direct {v2}, Landroid/service/notification/ZenModeConfig$ZenRule;-><init>()V

    .line 490
    .local v2, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, v2

    move v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/android/server/notification/ZenModeHelper;->populateZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;Landroid/service/notification/ZenModeConfig$ZenRule;IZ)Z

    .line 491
    invoke-direct {p0, v1, v2, p2, p3}, Lcom/android/server/notification/ZenModeHelper;->maybeRestoreRemovedRule(Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/app/AutomaticZenRule;I)Landroid/service/notification/ZenModeConfig$ZenRule;

    move-result-object v3

    move-object v9, v3

    .line 492
    .end local v2    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .local v9, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v3, v9, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v2, v3, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 493
    invoke-static {v1, p2}, Lcom/android/server/notification/ZenModeHelper;->maybeReplaceDefaultRule(Landroid/service/notification/ZenModeConfig;Landroid/app/AutomaticZenRule;)V

    .line 495
    iget-object v6, v9, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v1

    move v4, p3

    move-object v5, p4

    move v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    move-result v2

    if-eqz v2, :cond_c2

    .line 496
    iget-object v2, v9, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    monitor-exit v0

    return-object v2

    .line 498
    :cond_c2
    new-instance v2, Landroid/util/AndroidRuntimeException;

    const-string v3, "Could not create rule"

    invoke-direct {v2, v3}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .end local p3    # "origin":I
    .end local p4    # "reason":Ljava/lang/String;
    .end local p5    # "callingUid":I
    throw v2

    .line 483
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v9    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .restart local p3    # "origin":I
    .restart local p4    # "reason":Ljava/lang/String;
    .restart local p5    # "callingUid":I
    :cond_ca
    new-instance v1, Landroid/util/AndroidRuntimeException;

    const-string v2, "Could not create rule"

    invoke-direct {v1, v2}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .end local p3    # "origin":I
    .end local p4    # "reason":Ljava/lang/String;
    .end local p5    # "callingUid":I
    throw v1

    .line 500
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .restart local p3    # "origin":I
    .restart local p4    # "reason":Ljava/lang/String;
    .restart local p5    # "callingUid":I
    :goto_d2
    monitor-exit v0
    :try_end_d3
    .catchall {:try_start_64 .. :try_end_d3} :catchall_8b

    throw v1
.end method

.method public addCallback(Lcom/android/server/notification/ZenModeHelper$Callback;)V
    .registers 3
    .param p1, "callback"    # Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 284
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 285
    return-void
.end method

.method applyGlobalPolicyAsImplicitZenRule(Ljava/lang/String;ILandroid/app/NotificationManager$Policy;)V
    .registers 15
    .param p1, "callingPkg"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .param p3, "policy"    # Landroid/app/NotificationManager$Policy;

    .line 674
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_e

    .line 675
    const-string v0, "ZenModeHelper"

    const-string v1, "applyGlobalPolicyAsImplicitZenRule called with flag off!"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    return-void

    .line 678
    :cond_e
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 679
    :try_start_11
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_19

    .line 680
    monitor-exit v0

    return-void

    .line 712
    :catchall_17
    move-exception v1

    goto :goto_6b

    .line 682
    :cond_19
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 683
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    const/4 v2, 0x0

    .line 684
    .local v2, "isNew":Z
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-static {p1}, Lcom/android/server/notification/ZenModeHelper;->implicitRuleId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 685
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-nez v3, :cond_41

    .line 686
    const/4 v2, 0x1

    .line 687
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->newImplicitZenRule(Ljava/lang/String;)Landroid/service/notification/ZenModeConfig$ZenRule;

    move-result-object v4

    move-object v3, v4

    .line 688
    const/4 v4, 0x1

    iput v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 689
    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v5, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v8, v2

    move-object v9, v3

    goto :goto_43

    .line 685
    :cond_41
    move v8, v2

    move-object v9, v3

    .line 693
    .end local v2    # "isNew":Z
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .local v8, "isNew":Z
    .local v9, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :goto_43
    iget v2, v9, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicyUserModifiedFields:I

    if-nez v2, :cond_69

    .line 694
    invoke-static {p3}, Landroid/service/notification/ZenAdapters;->notificationPolicyToZenPolicy(Landroid/app/NotificationManager$Policy;)Landroid/service/notification/ZenPolicy;

    move-result-object v2

    .line 695
    .local v2, "newZenPolicy":Landroid/service/notification/ZenPolicy;
    if-eqz v8, :cond_5a

    .line 701
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/service/notification/ZenPolicy;->overwrittenWith(Landroid/service/notification/ZenPolicy;)Landroid/service/notification/ZenPolicy;

    move-result-object v3

    move-object v2, v3

    move-object v10, v2

    goto :goto_5b

    .line 695
    :cond_5a
    move-object v10, v2

    .line 703
    .end local v2    # "newZenPolicy":Landroid/service/notification/ZenPolicy;
    .local v10, "newZenPolicy":Landroid/service/notification/ZenPolicy;
    :goto_5b
    const/4 v2, 0x0

    invoke-direct {p0, v9, v10, v2, v8}, Lcom/android/server/notification/ZenModeHelper;->updatePolicy(Landroid/service/notification/ZenModeConfig$ZenRule;Landroid/service/notification/ZenPolicy;ZZ)Z

    .line 709
    const-string v6, "applyGlobalPolicyAsImplicitZenRule"

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v2, p0

    move-object v3, v1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 712
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v8    # "isNew":Z
    .end local v9    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v10    # "newZenPolicy":Landroid/service/notification/ZenPolicy;
    :cond_69
    monitor-exit v0

    .line 713
    return-void

    .line 712
    :goto_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_11 .. :try_end_6c} :catchall_17

    throw v1
.end method

.method applyGlobalZenModeAsImplicitZenRule(Ljava/lang/String;II)V
    .registers 13
    .param p1, "callingPkg"    # Ljava/lang/String;
    .param p2, "callingUid"    # I
    .param p3, "zenMode"    # I

    .line 612
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_e

    .line 613
    const-string v0, "ZenModeHelper"

    const-string v1, "applyGlobalZenModeAsImplicitZenRule called with flag off!"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    return-void

    .line 616
    :cond_e
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 617
    :try_start_11
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_1a

    .line 618
    monitor-exit v0

    return-void

    .line 658
    :catchall_17
    move-exception v1

    goto/16 :goto_91

    .line 620
    :cond_1a
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 621
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-static {p1}, Lcom/android/server/notification/ZenModeHelper;->implicitRuleId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    move-object v8, v2

    .line 622
    .local v8, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    const/4 v2, 0x0

    if-nez p3, :cond_4e

    .line 624
    if-eqz v8, :cond_8f

    .line 625
    new-instance v5, Landroid/service/notification/Condition;

    iget-object v3, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 626
    const v6, 0x1040a8e

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v3, v4, v2}, Landroid/service/notification/Condition;-><init>(Landroid/net/Uri;Ljava/lang/String;I)V

    .line 628
    .local v5, "deactivated":Landroid/service/notification/Condition;
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v6, 0x4

    move-object v2, p0

    move-object v3, v1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setAutomaticZenRuleStateLocked(Landroid/service/notification/ZenModeConfig;Ljava/util/List;Landroid/service/notification/Condition;II)V

    .line 630
    .end local v5    # "deactivated":Landroid/service/notification/Condition;
    goto :goto_8f

    .line 634
    :cond_4e
    if-nez v8, :cond_68

    .line 635
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->newImplicitZenRule(Ljava/lang/String;)Landroid/service/notification/ZenModeConfig$ZenRule;

    move-result-object v3

    move-object v8, v3

    .line 642
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v3

    invoke-virtual {v3}, Landroid/service/notification/ZenPolicy;->copy()Landroid/service/notification/ZenPolicy;

    move-result-object v3

    iput-object v3, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 643
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v4, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    :cond_68
    iget v3, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->userModifiedFields:I

    and-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_70

    .line 648
    iput p3, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    .line 650
    :cond_70
    iput-boolean v2, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 651
    new-instance v2, Landroid/service/notification/Condition;

    iget-object v3, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 652
    const v5, 0x1040a8d

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Landroid/service/notification/Condition;-><init>(Landroid/net/Uri;Ljava/lang/String;I)V

    iput-object v2, v8, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 655
    const-string v6, "applyGlobalZenModeAsImplicitZenRule"

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object v2, p0

    move-object v3, v1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 658
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v8    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_8f
    :goto_8f
    monitor-exit v0

    .line 659
    return-void

    .line 658
    :goto_91
    monitor-exit v0
    :try_end_92
    .catchall {:try_start_11 .. :try_end_92} :catchall_17

    throw v1
.end method

.method protected applyRestrictions()V
    .registers 25
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2191
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v3, 0x1

    if-eqz v1, :cond_9

    move v1, v3

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    .line 2192
    .local v1, "zenOn":Z
    :goto_a
    iget v4, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    if-ne v4, v3, :cond_10

    move v4, v3

    goto :goto_11

    :cond_10
    const/4 v4, 0x0

    .line 2193
    .local v4, "zenPriorityOnly":Z
    :goto_11
    iget v5, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_18

    move v5, v3

    goto :goto_19

    :cond_18
    const/4 v5, 0x0

    .line 2194
    .local v5, "zenSilence":Z
    :goto_19
    iget v7, v0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_20

    move v7, v3

    goto :goto_21

    :cond_20
    const/4 v7, 0x0

    .line 2195
    .local v7, "zenAlarmsOnly":Z
    :goto_21
    iget-object v9, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v9}, Landroid/app/NotificationManager$Policy;->allowCalls()Z

    move-result v9

    nop

    if-eqz v9, :cond_34

    iget-object v9, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    .line 2196
    invoke-virtual {v9}, Landroid/app/NotificationManager$Policy;->allowCallsFrom()I

    move-result v9

    if-nez v9, :cond_34

    move v9, v3

    goto :goto_35

    :cond_34
    const/4 v9, 0x0

    :goto_35
    nop

    .line 2197
    .local v9, "allowCalls":Z
    iget-object v10, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v10}, Landroid/app/NotificationManager$Policy;->allowRepeatCallers()Z

    move-result v10

    .line 2198
    .local v10, "allowRepeatCallers":Z
    iget-object v11, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v11}, Landroid/app/NotificationManager$Policy;->allowSystem()Z

    move-result v11

    .line 2199
    .local v11, "allowSystem":Z
    iget-object v12, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v12}, Landroid/app/NotificationManager$Policy;->allowMedia()Z

    move-result v12

    .line 2200
    .local v12, "allowMedia":Z
    iget-object v13, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v13}, Landroid/app/NotificationManager$Policy;->allowAlarms()Z

    move-result v13

    .line 2203
    .local v13, "allowAlarms":Z
    const-wide/16 v14, 0x0

    if-nez v1, :cond_5c

    iget-wide v2, v0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    const-wide/16 v16, 0x1

    and-long v2, v2, v16

    cmp-long v2, v2, v14

    if-eqz v2, :cond_5d

    :cond_5c
    goto :goto_5f

    :cond_5d
    const/4 v2, 0x0

    goto :goto_60

    :goto_5f
    const/4 v2, 0x1

    .line 2206
    .local v2, "muteNotifications":Z
    :goto_60
    if-nez v7, :cond_7b

    if-eqz v4, :cond_68

    if-nez v9, :cond_68

    if-eqz v10, :cond_69

    :cond_68
    goto :goto_6c

    :cond_69
    move/from16 v16, v9

    goto :goto_7d

    :goto_6c
    move/from16 v16, v9

    .end local v9    # "allowCalls":Z
    .local v16, "allowCalls":Z
    iget-wide v8, v0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    const-wide/16 v17, 0x2

    and-long v8, v8, v17

    cmp-long v8, v8, v14

    if-eqz v8, :cond_79

    goto :goto_7d

    :cond_79
    const/4 v8, 0x0

    goto :goto_7e

    .end local v16    # "allowCalls":Z
    .restart local v9    # "allowCalls":Z
    :cond_7b
    move/from16 v16, v9

    .end local v9    # "allowCalls":Z
    .restart local v16    # "allowCalls":Z
    :goto_7d
    const/4 v8, 0x1

    .line 2210
    .local v8, "muteCalls":Z
    :goto_7e
    if-eqz v4, :cond_84

    if-nez v13, :cond_84

    const/4 v9, 0x1

    goto :goto_85

    :cond_84
    const/4 v9, 0x0

    .line 2212
    .local v9, "muteAlarms":Z
    :goto_85
    if-eqz v4, :cond_8b

    if-nez v12, :cond_8b

    const/4 v14, 0x1

    goto :goto_8c

    :cond_8b
    const/4 v14, 0x0

    .line 2214
    .local v14, "muteMedia":Z
    :goto_8c
    if-nez v7, :cond_92

    if-eqz v4, :cond_93

    if-nez v11, :cond_93

    :cond_92
    goto :goto_95

    :cond_93
    const/4 v15, 0x0

    goto :goto_96

    :goto_95
    const/4 v15, 0x1

    .line 2216
    .local v15, "muteSystem":Z
    :goto_96
    nop

    nop

    if-nez v5, :cond_a8

    nop

    if-eqz v4, :cond_a6

    iget-object v3, v0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    .line 2217
    invoke-static {v3}, Landroid/service/notification/ZenModeConfig;->areAllZenBehaviorSoundsMuted(Landroid/app/NotificationManager$Policy;)Z

    move-result v3

    if-eqz v3, :cond_a6

    goto :goto_a8

    :cond_a6
    const/4 v3, 0x0

    goto :goto_a9

    :cond_a8
    :goto_a8
    const/4 v3, 0x1

    :goto_a9
    nop

    .line 2219
    .local v3, "muteEverything":Z
    sget-object v18, Landroid/media/AudioAttributes;->SDK_USAGES:Landroid/util/IntArray;

    invoke-virtual/range {v18 .. v18}, Landroid/util/IntArray;->toArray()[I

    move-result-object v6

    move/from16 v18, v1

    .end local v1    # "zenOn":Z
    .local v18, "zenOn":Z
    array-length v1, v6

    move/from16 v19, v3

    const/4 v3, 0x0

    .end local v3    # "muteEverything":Z
    .local v19, "muteEverything":Z
    :goto_b6
    if-ge v3, v1, :cond_163

    move/from16 v20, v1

    aget v1, v6, v3

    .line 2220
    .local v1, "usage":I
    move/from16 v21, v5

    .end local v5    # "zenSilence":Z
    .local v21, "zenSilence":Z
    sget-object v5, Landroid/media/AudioAttributes;->SUPPRESSIBLE_USAGES:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v5

    .line 2221
    .local v5, "suppressionBehavior":I
    move-object/from16 v22, v6

    const/4 v6, 0x3

    if-ne v5, v6, :cond_d5

    .line 2222
    move/from16 v6, v19

    .end local v19    # "muteEverything":Z
    .local v6, "muteEverything":Z
    move/from16 v19, v7

    const/4 v7, 0x0

    .end local v7    # "zenAlarmsOnly":Z
    .local v19, "zenAlarmsOnly":Z
    invoke-virtual {v0, v4, v7, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    move/from16 v23, v2

    goto/16 :goto_153

    .line 2223
    .end local v6    # "muteEverything":Z
    .restart local v7    # "zenAlarmsOnly":Z
    .local v19, "muteEverything":Z
    :cond_d5
    move/from16 v6, v19

    move/from16 v19, v7

    .end local v7    # "zenAlarmsOnly":Z
    .restart local v6    # "muteEverything":Z
    .local v19, "zenAlarmsOnly":Z
    const/4 v7, 0x1

    if-ne v5, v7, :cond_ea

    .line 2224
    if-nez v2, :cond_e0

    if-eqz v6, :cond_e1

    :cond_e0
    goto :goto_e2

    :cond_e1
    const/4 v7, 0x0

    :goto_e2
    invoke-virtual {v0, v4, v7, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    move/from16 v23, v2

    const/4 v7, 0x0

    goto/16 :goto_153

    .line 2225
    :cond_ea
    const/4 v7, 0x2

    if-ne v5, v7, :cond_fd

    .line 2226
    if-nez v8, :cond_f1

    if-eqz v6, :cond_f2

    :cond_f1
    goto :goto_f4

    :cond_f2
    const/4 v7, 0x0

    goto :goto_f5

    :goto_f4
    const/4 v7, 0x1

    :goto_f5
    invoke-virtual {v0, v4, v7, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    move/from16 v23, v2

    const/4 v7, 0x0

    goto/16 :goto_153

    .line 2227
    :cond_fd
    const/4 v7, 0x4

    if-ne v5, v7, :cond_10f

    .line 2228
    if-nez v9, :cond_104

    if-eqz v6, :cond_105

    :cond_104
    goto :goto_107

    :cond_105
    const/4 v7, 0x0

    goto :goto_108

    :goto_107
    const/4 v7, 0x1

    :goto_108
    invoke-virtual {v0, v4, v7, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    move/from16 v23, v2

    const/4 v7, 0x0

    goto :goto_153

    .line 2229
    :cond_10f
    const/4 v7, 0x5

    if-ne v5, v7, :cond_121

    .line 2230
    if-nez v14, :cond_116

    if-eqz v6, :cond_117

    :cond_116
    goto :goto_119

    :cond_117
    const/4 v7, 0x0

    goto :goto_11a

    :goto_119
    const/4 v7, 0x1

    :goto_11a
    invoke-virtual {v0, v4, v7, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    move/from16 v23, v2

    const/4 v7, 0x0

    goto :goto_153

    .line 2231
    :cond_121
    const/4 v7, 0x6

    if-ne v5, v7, :cond_14d

    .line 2232
    const/16 v7, 0xd

    if-ne v1, v7, :cond_13d

    .line 2234
    if-nez v15, :cond_12c

    if-eqz v6, :cond_12d

    :cond_12c
    goto :goto_12f

    :cond_12d
    const/4 v7, 0x0

    goto :goto_130

    :goto_12f
    const/4 v7, 0x1

    :goto_130
    move/from16 v23, v2

    .end local v2    # "muteNotifications":Z
    .local v23, "muteNotifications":Z
    const/16 v2, 0x1c

    invoke-virtual {v0, v4, v7, v1, v2}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZII)V

    .line 2236
    const/4 v2, 0x3

    const/4 v7, 0x0

    invoke-virtual {v0, v4, v7, v1, v2}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZII)V

    goto :goto_153

    .line 2238
    .end local v23    # "muteNotifications":Z
    .restart local v2    # "muteNotifications":Z
    :cond_13d
    move/from16 v23, v2

    const/4 v2, 0x3

    const/4 v7, 0x0

    .end local v2    # "muteNotifications":Z
    .restart local v23    # "muteNotifications":Z
    if-nez v15, :cond_145

    if-eqz v6, :cond_146

    :cond_145
    goto :goto_148

    :cond_146
    move v2, v7

    goto :goto_149

    :goto_148
    const/4 v2, 0x1

    :goto_149
    invoke-virtual {v0, v4, v2, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    goto :goto_153

    .line 2241
    .end local v23    # "muteNotifications":Z
    .restart local v2    # "muteNotifications":Z
    :cond_14d
    move/from16 v23, v2

    const/4 v7, 0x0

    .end local v2    # "muteNotifications":Z
    .restart local v23    # "muteNotifications":Z
    invoke-virtual {v0, v4, v6, v1}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZI)V

    .line 2219
    .end local v1    # "usage":I
    .end local v5    # "suppressionBehavior":I
    :goto_153
    add-int/lit8 v3, v3, 0x1

    move/from16 v7, v19

    move/from16 v1, v20

    move/from16 v5, v21

    move/from16 v2, v23

    move/from16 v19, v6

    move-object/from16 v6, v22

    goto/16 :goto_b6

    .line 2244
    .end local v6    # "muteEverything":Z
    .end local v21    # "zenSilence":Z
    .end local v23    # "muteNotifications":Z
    .restart local v2    # "muteNotifications":Z
    .local v5, "zenSilence":Z
    .restart local v7    # "zenAlarmsOnly":Z
    .local v19, "muteEverything":Z
    :cond_163
    return-void
.end method

.method protected applyRestrictions(ZZI)V
    .registers 5
    .param p1, "zenPriorityOnly"    # Z
    .param p2, "mute"    # Z
    .param p3, "usage"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2261
    const/4 v0, 0x3

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZII)V

    .line 2262
    const/16 v0, 0x1c

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions(ZZII)V

    .line 2263
    return-void
.end method

.method protected applyRestrictions(ZZII)V
    .registers 9
    .param p1, "zenPriorityOnly"    # Z
    .param p2, "mute"    # Z
    .param p3, "usage"    # I
    .param p4, "code"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2249
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2251
    .local v0, "ident":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mAppOps:Landroid/app/AppOpsManager;

    .line 2252
    nop

    .line 2253
    if-eqz p1, :cond_e

    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mPriorityOnlyDndExemptPackages:[Ljava/lang/String;

    goto :goto_f

    .line 2255
    :catchall_c
    move-exception v2

    goto :goto_17

    .line 2253
    :cond_e
    const/4 v3, 0x0

    .line 2251
    :goto_f
    invoke-virtual {v2, p4, p3, p2, v3}, Landroid/app/AppOpsManager;->setRestriction(III[Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_c

    .line 2255
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2256
    nop

    .line 2257
    return-void

    .line 2255
    :goto_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2256
    throw v2
.end method

.method protected applyZenToRingerMode()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2268
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    if-nez v0, :cond_5

    return-void

    .line 2270
    :cond_5
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    invoke-virtual {v0}, Landroid/media/AudioManagerInternal;->getRingerModeInternal()I

    move-result v0

    .line 2271
    .local v0, "ringerModeInternal":I
    move v1, v0

    .line 2272
    .local v1, "newRingerModeInternal":I
    iget v2, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    packed-switch v2, :pswitch_data_34

    goto :goto_28

    .line 2275
    :pswitch_12
    if-eqz v0, :cond_28

    .line 2276
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/notification/ZenModeHelper;->setPreviousRingerModeSetting(Ljava/lang/Integer;)V

    .line 2277
    const/4 v1, 0x0

    goto :goto_28

    .line 2282
    :pswitch_1d
    goto :goto_28

    .line 2284
    :pswitch_1e
    if-nez v0, :cond_28

    .line 2285
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->getPreviousRingerModeSetting()I

    move-result v1

    .line 2286
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/server/notification/ZenModeHelper;->setPreviousRingerModeSetting(Ljava/lang/Integer;)V

    .line 2290
    :cond_28
    :goto_28
    const/4 v2, -0x1

    if-eq v1, v2, :cond_32

    .line 2291
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    const-string v3, "ZenModeHelper"

    invoke-virtual {v2, v1, v3}, Landroid/media/AudioManagerInternal;->setRingerModeInternal(ILjava/lang/String;)V

    .line 2293
    :cond_32
    return-void

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1d
        :pswitch_12
        :pswitch_12
    .end packed-switch
.end method

.method public canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z
    .registers 9
    .param p1, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1018
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1019
    .local v0, "callingUid":I
    const/4 v1, 0x1

    if-eqz v0, :cond_b

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_c

    :cond_b
    goto :goto_39

    .line 1021
    :cond_c
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.MANAGE_NOTIFICATIONS"

    invoke-virtual {v2, v3}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_17

    .line 1023
    return v1

    .line 1025
    :cond_17
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    .line 1026
    .local v2, "packages":[Ljava/lang/String;
    if-eqz v2, :cond_37

    .line 1027
    array-length v3, v2

    .line 1028
    .local v3, "packageCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_25
    if-ge v4, v3, :cond_37

    .line 1029
    aget-object v5, v2, v4

    invoke-virtual {p1}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_34

    .line 1030
    return v1

    .line 1028
    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    .line 1034
    .end local v3    # "packageCount":I
    .end local v4    # "i":I
    :cond_37
    const/4 v1, 0x0

    return v1

    .line 1020
    .end local v2    # "packages":[Ljava/lang/String;
    :goto_39
    return v1
.end method

.method protected cleanUpCallersAfter(J)V
    .registers 4
    .param p1, "timeThreshold"    # J

    .line 274
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/notification/ZenModeFiltering;->cleanUpCallersAfter(J)V

    .line 275
    return-void
.end method

.method protected createZenUpgradeNotification()Landroid/app/Notification;
    .registers 11
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2624
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2625
    .local v0, "extras":Landroid/os/Bundle;
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2626
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1040456

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2625
    const-string v2, "android.substName"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2627
    const v1, 0x1040a97

    .line 2628
    .local v1, "title":I
    const v2, 0x1040a96

    .line 2629
    .local v2, "content":I
    const v3, 0x10805cf

    .line 2630
    .local v3, "drawable":I
    nop

    .line 2631
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->getConsolidatedNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v4

    iget v4, v4, Landroid/app/NotificationManager$Policy;->suppressedVisualEffects:I

    .line 2630
    invoke-static {v4}, Landroid/app/NotificationManager$Policy;->areAllVisualEffectsSuppressed(I)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 2632
    const v1, 0x1040a99

    .line 2633
    const v2, 0x1040a98

    .line 2634
    const v3, 0x10803dd

    .line 2637
    :cond_36
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.settings.ZEN_MODE_ONBOARDING"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2638
    .local v4, "onboardingIntent":Landroid/content/Intent;
    const v5, 0x10008000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2639
    new-instance v5, Landroid/app/Notification$Builder;

    iget-object v6, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    sget-object v7, Lcom/android/internal/notification/SystemNotificationChannels;->DO_NOT_DISTURB:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 2640
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 2641
    const v7, 0x1080590

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v5

    iget-object v7, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2642
    invoke-static {v7, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v5

    iget-object v7, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2643
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v5

    iget-object v7, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2644
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v5

    iget-object v7, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    .line 2645
    const/4 v8, 0x0

    const/high16 v9, 0xc000000

    invoke-static {v7, v8, v4, v9}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 2647
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 2648
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 2649
    invoke-virtual {v5, v0}, Landroid/app/Notification$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object v5

    new-instance v6, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v6}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 2650
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v5

    .line 2651
    invoke-virtual {v5}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v5

    .line 2639
    return-object v5
.end method

.method dump(Landroid/util/proto/ProtoOutputStream;)V
    .registers 9
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    .line 1602
    const-wide v0, 0x10e00000001L

    iget v2, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1603
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1604
    :try_start_d
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    const-wide v2, 0x20b00000002L

    if-eqz v1, :cond_22

    .line 1605
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-virtual {v1, p1, v2, v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    goto :goto_22

    .line 1616
    :catchall_20
    move-exception v1

    goto :goto_6b

    .line 1607
    :cond_22
    :goto_22
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1608
    .local v4, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-boolean v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    if-eqz v5, :cond_50

    iget-object v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    if-eqz v5, :cond_50

    iget-object v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    iget v5, v5, Landroid/service/notification/Condition;->state:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_50

    iget-boolean v5, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    if-nez v5, :cond_50

    .line 1611
    invoke-virtual {v4, p1, v2, v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 1613
    .end local v4    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_50
    goto :goto_2e

    .line 1614
    :cond_51
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v1

    const-wide v2, 0x10b00000005L

    invoke-virtual {v1, p1, v2, v3}, Landroid/app/NotificationManager$Policy;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 1615
    iget-wide v1, p0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    const-wide v3, 0x10500000003L

    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 1616
    monitor-exit v0

    .line 1617
    return-void

    .line 1616
    :goto_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_d .. :try_end_6c} :catchall_20

    throw v1
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1620
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1621
    const-string/jumbo v0, "mZenMode="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1622
    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    invoke-static {v0}, Landroid/provider/Settings$Global;->zenModeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1623
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1624
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mConsolidatedPolicy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v1}, Landroid/app/NotificationManager$Policy;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1625
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1626
    :try_start_33
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1627
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3a
    if-ge v2, v1, :cond_69

    .line 1628
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "mConfigs[u="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig;

    invoke-static {p1, p2, v3, v4}, Lcom/android/server/notification/ZenModeHelper;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Landroid/service/notification/ZenModeConfig;)V

    .line 1627
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    .line 1630
    .end local v1    # "N":I
    .end local v2    # "i":I
    :catchall_67
    move-exception v1

    goto :goto_a1

    .line 1627
    .restart local v1    # "N":I
    .restart local v2    # "i":I
    :cond_69
    nop

    .line 1630
    .end local v1    # "N":I
    .end local v2    # "i":I
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_33 .. :try_end_6b} :catchall_67

    .line 1631
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "mUser="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mUser:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 1632
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1633
    :try_start_7c
    const-string/jumbo v0, "mConfig"

    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-static {p1, p2, v0, v2}, Lcom/android/server/notification/ZenModeHelper;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Landroid/service/notification/ZenModeConfig;)V

    .line 1634
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_7c .. :try_end_85} :catchall_9e

    .line 1636
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "mSuppressedEffects="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintWriter;->println(J)V

    .line 1637
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/notification/ZenModeFiltering;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 1638
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConditions:Lcom/android/server/notification/ZenModeConditions;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/notification/ZenModeConditions;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 1639
    return-void

    .line 1634
    :catchall_9e
    move-exception v0

    :try_start_9f
    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw v0

    .line 1630
    :goto_a1
    :try_start_a1
    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_67

    throw v1
.end method

.method protected evaluateZenModeLocked(ILjava/lang/String;Z)V
    .registers 10
    .param p1, "origin"    # I
    .param p2, "reason"    # Ljava/lang/String;
    .param p3, "setRingerMode"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mConfigLock"
        }
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2003
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_b

    const-string v0, "ZenModeHelper"

    const-string v1, "evaluateZenMode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v0, :cond_10

    return-void

    .line 2005
    :cond_10
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    const/4 v1, 0x0

    if-nez v0, :cond_17

    move v0, v1

    goto :goto_1d

    .line 2006
    :cond_17
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v0}, Landroid/app/NotificationManager$Policy;->hashCode()I

    move-result v0

    :goto_1d
    nop

    .line 2007
    .local v0, "policyHashBefore":I
    iget v2, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    .line 2008
    .local v2, "zenBefore":I
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->computeZenMode()I

    move-result v3

    .line 2009
    .local v3, "zen":I
    invoke-static {v3, p2}, Lcom/android/server/notification/ZenLog;->traceSetZenMode(ILjava/lang/String;)V

    .line 2010
    iput v3, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    .line 2011
    iget v4, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    invoke-virtual {p0, v4}, Lcom/android/server/notification/ZenModeHelper;->setZenModeSetting(I)V

    .line 2012
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/ZenModeHelper;->updateAndApplyConsolidatedPolicyAndDeviceEffects(ILjava/lang/String;)V

    .line 2013
    if-eqz p3, :cond_43

    const/4 v4, 0x1

    nop

    if-ne v3, v2, :cond_41

    if-ne v3, v4, :cond_43

    iget-object v5, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    .line 2015
    invoke-virtual {v5}, Landroid/app/NotificationManager$Policy;->hashCode()I

    move-result v5

    if-eq v0, v5, :cond_43

    :cond_41
    move v1, v4

    goto :goto_44

    :cond_43
    nop

    :goto_44
    nop

    .line 2016
    .local v1, "shouldApplyToRinger":Z
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-static {v4, v1}, Lcom/android/server/notification/ZenModeHelper$H;->-$$Nest$mpostUpdateRingerAndAudio(Lcom/android/server/notification/ZenModeHelper$H;Z)V

    .line 2017
    if-eq v3, v2, :cond_51

    .line 2018
    iget-object v4, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-static {v4}, Lcom/android/server/notification/ZenModeHelper$H;->-$$Nest$mpostDispatchOnZenModeChanged(Lcom/android/server/notification/ZenModeHelper$H;)V

    .line 2020
    :cond_51
    return-void
.end method

.method public getAutomaticZenRule(Ljava/lang/String;)Landroid/app/AutomaticZenRule;
    .registers 5
    .param p1, "id"    # Ljava/lang/String;

    .line 443
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 444
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0

    return-object v2

    .line 446
    :catchall_a
    move-exception v1

    goto :goto_26

    .line 445
    :cond_c
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 446
    .local v1, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_a

    .line 447
    if-nez v1, :cond_1a

    return-object v2

    .line 448
    :cond_1a
    invoke-virtual {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 449
    invoke-direct {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->zenRuleToAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Landroid/app/AutomaticZenRule;

    move-result-object v0

    return-object v0

    .line 451
    :cond_25
    return-object v2

    .line 446
    .end local v1    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :goto_26
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_a

    throw v1
.end method

.method getAutomaticZenRuleState(Ljava/lang/String;)I
    .registers 6
    .param p1, "id"    # Ljava/lang/String;

    .line 884
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 885
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    const/4 v2, 0x2

    if-nez v1, :cond_c

    .line 886
    monitor-exit v0

    return v2

    .line 893
    :catchall_a
    move-exception v1

    goto :goto_2d

    .line 888
    :cond_c
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 889
    .local v1, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v1, :cond_1e

    invoke-virtual {p0, v1}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v3

    if-nez v3, :cond_1f

    :cond_1e
    goto :goto_2b

    .line 892
    :cond_1f
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    if-eqz v2, :cond_28

    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    iget v2, v2, Landroid/service/notification/Condition;->state:I

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    :goto_29
    monitor-exit v0

    return v2

    .line 890
    :goto_2b
    monitor-exit v0

    return v2

    .line 893
    .end local v1    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_a

    throw v1
.end method

.method getAutomaticZenRules()Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/app/AutomaticZenRule;",
            ">;"
        }
    .end annotation

    .line 433
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->getZenRules()Ljava/util/List;

    move-result-object v0

    .line 434
    .local v0, "ruleList":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    new-instance v1, Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 435
    .local v1, "rules":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroid/app/AutomaticZenRule;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 436
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->zenRuleToAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Landroid/app/AutomaticZenRule;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    goto :goto_11

    .line 438
    :cond_27
    return-object v1
.end method

.method public getConfig()Landroid/service/notification/ZenModeConfig;
    .registers 3

    .line 1852
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1853
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1854
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public getConsolidatedNotificationPolicy()Landroid/app/NotificationManager$Policy;
    .registers 2

    .line 1861
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v0}, Landroid/app/NotificationManager$Policy;->copy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentInstanceCount(Landroid/content/ComponentName;)I
    .registers 7
    .param p1, "cn"    # Landroid/content/ComponentName;

    .line 986
    if-nez p1, :cond_4

    .line 987
    const/4 v0, 0x0

    return v0

    .line 989
    :cond_4
    const/4 v0, 0x0

    .line 990
    .local v0, "count":I
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v1

    .line 991
    :try_start_8
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v2, v2, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 992
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    invoke-virtual {p1, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_30

    iget-object v4, v3, Landroid/service/notification/ZenModeConfig$ZenRule;->configurationActivity:Landroid/content/ComponentName;

    invoke-virtual {p1, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    :cond_30
    goto :goto_33

    .line 996
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :catchall_31
    move-exception v2

    goto :goto_38

    .line 993
    .restart local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :goto_33
    add-int/lit8 v0, v0, 0x1

    .line 995
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_35
    goto :goto_14

    .line 996
    :cond_36
    monitor-exit v1

    .line 997
    return v0

    .line 996
    :goto_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_8 .. :try_end_39} :catchall_31

    throw v2
.end method

.method protected getDefaultZenPolicy()Landroid/service/notification/ZenPolicy;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1869
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v0}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    return-object v0
.end method

.method public getLooper()Landroid/os/Looper;
    .registers 2

    .line 247
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public getNotificationPolicy()Landroid/app/NotificationManager$Policy;
    .registers 3

    .line 1756
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1757
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-static {v1}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy(Landroid/service/notification/ZenModeConfig;)Landroid/app/NotificationManager$Policy;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1758
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method getNotificationPolicyFromImplicitZenRule(Ljava/lang/String;)Landroid/app/NotificationManager$Policy;
    .registers 6
    .param p1, "callingPkg"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 727
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_12

    .line 728
    const-string v0, "ZenModeHelper"

    const-string v1, "getNotificationPolicyFromImplicitZenRule called with flag off!"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v0

    return-object v0

    .line 731
    :cond_12
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 732
    :try_start_15
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_1e

    .line 733
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 746
    :catchall_1c
    move-exception v1

    goto :goto_42

    .line 735
    :cond_1e
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v1, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-static {p1}, Lcom/android/server/notification/ZenModeHelper;->implicitRuleId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 736
    .local v1, "implicitRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v1, :cond_3c

    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-eqz v2, :cond_3c

    .line 742
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    invoke-virtual {v2, v3}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy(Landroid/service/notification/ZenPolicy;)Landroid/app/NotificationManager$Policy;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 744
    :cond_3c
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->getNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 746
    .end local v1    # "implicitRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_15 .. :try_end_43} :catchall_1c

    throw v1
.end method

.method public getSuppressedEffects()J
    .registers 3

    .line 406
    iget-wide v0, p0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    return-wide v0
.end method

.method public getZenMode()I
    .registers 2

    .line 410
    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    return v0
.end method

.method public getZenModeListenerInterruptionFilter()I
    .registers 2

    .line 383
    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    invoke-static {v0}, Landroid/app/NotificationManager;->zenModeToInterruptionFilter(I)I

    move-result v0

    return v0
.end method

.method public getZenRules()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/service/notification/ZenModeConfig$ZenRule;",
            ">;"
        }
    .end annotation

    .line 415
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 416
    .local v0, "rules":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v1

    .line 417
    :try_start_8
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v2, :cond_10

    monitor-exit v1

    return-object v0

    .line 423
    :catchall_e
    move-exception v2

    goto :goto_34

    .line 418
    :cond_10
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v2, v2, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 419
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 420
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_31
    goto :goto_1c

    .line 423
    :cond_32
    monitor-exit v1

    .line 424
    return-object v0

    .line 423
    :goto_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_8 .. :try_end_35} :catchall_e

    throw v2
.end method

.method public initZenMode()V
    .registers 8

    .line 292
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_c

    const-string v0, "ZenModeHelper"

    const-string/jumbo v1, "initZenMode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_c
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 297
    :try_start_f
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    const-string/jumbo v4, "init"

    const/4 v5, 0x1

    const/16 v6, 0x3e8

    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/ZenModeHelper;->updateConfigAndZenModeLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;ZI)V

    .line 299
    monitor-exit v0

    .line 300
    return-void

    .line 299
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_f .. :try_end_20} :catchall_1e

    throw v1
.end method

.method public isCall(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 266
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/ZenModeFiltering;->isCall(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    return v0
.end method

.method public matchesCallFilter(Landroid/os/UserHandle;Landroid/os/Bundle;Lcom/android/server/notification/ValidateNotificationPeople;IFI)Z
    .registers 19
    .param p1, "userHandle"    # Landroid/os/UserHandle;
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "validator"    # Lcom/android/server/notification/ValidateNotificationPeople;
    .param p4, "contactsTimeoutMs"    # I
    .param p5, "timeoutAffinity"    # F
    .param p6, "callingUid"    # I

    .line 258
    move-object v1, p0

    iget-object v2, v1, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v2

    .line 259
    :try_start_4
    iget-object v3, v1, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    iget v4, v1, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    iget-object v5, v1, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-static/range {v3 .. v11}, Lcom/android/server/notification/ZenModeFiltering;->matchesCallFilter(Landroid/content/Context;ILandroid/app/NotificationManager$Policy;Landroid/os/UserHandle;Landroid/os/Bundle;Lcom/android/server/notification/ValidateNotificationPeople;IFI)Z

    move-result v0

    monitor-exit v2

    return v0

    .line 262
    :catchall_19
    move-exception v0

    monitor-exit v2
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_19

    throw v0
.end method

.method public onSystemReady()V
    .registers 3

    .line 303
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_c

    const-string v0, "ZenModeHelper"

    const-string/jumbo v1, "onSystemReady"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_c
    const-class v0, Landroid/media/AudioManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManagerInternal;

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    .line 305
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    if-eqz v0, :cond_21

    .line 306
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mAudioManager:Landroid/media/AudioManagerInternal;

    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mRingerModeDelegate:Lcom/android/server/notification/ZenModeHelper$RingerModeDelegate;

    invoke-virtual {v0, v1}, Landroid/media/AudioManagerInternal;->setRingerModeDelegate(Landroid/media/AudioManagerInternal$RingerModeDelegate;)V

    .line 308
    :cond_21
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mPm:Landroid/content/pm/PackageManager;

    .line 309
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mHandler:Lcom/android/server/notification/ZenModeHelper$H;

    invoke-static {v0}, Lcom/android/server/notification/ZenModeHelper$H;->-$$Nest$mpostMetricsTimer(Lcom/android/server/notification/ZenModeHelper$H;)V

    .line 310
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->cleanUpZenRules()V

    .line 311
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/notification/ZenModeHelper;->mIsSystemServicesReady:Z

    .line 312
    iget v0, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    invoke-direct {p0, v0}, Lcom/android/server/notification/ZenModeHelper;->showZenUpgradeNotification(I)V

    .line 313
    return-void
.end method

.method public onUserRemoved(I)V
    .registers 5
    .param p1, "user"    # I

    .line 339
    if-gez p1, :cond_3

    return-void

    .line 340
    :cond_3
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_1e

    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUserRemoved u="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    :cond_1e
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v0

    .line 342
    :try_start_21
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 343
    monitor-exit v0

    .line 344
    return-void

    .line 343
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public onUserSwitched(I)V
    .registers 3
    .param p1, "user"    # I

    .line 335
    const-string/jumbo v0, "onUserSwitched"

    invoke-direct {p0, p1, v0}, Lcom/android/server/notification/ZenModeHelper;->loadConfigForUser(ILjava/lang/String;)V

    .line 336
    return-void
.end method

.method public onUserUnlocked(I)V
    .registers 3
    .param p1, "user"    # I

    .line 349
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 350
    return-void

    .line 353
    :cond_9
    const-string/jumbo v0, "onUserUnlocked"

    invoke-direct {p0, p1, v0}, Lcom/android/server/notification/ZenModeHelper;->loadConfigForUser(ILjava/lang/String;)V

    .line 354
    return-void
.end method

.method public pullRules(Ljava/util/List;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/StatsEvent;",
            ">;)V"
        }
    .end annotation

    .line 2355
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/util/StatsEvent;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v3, v1, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2356
    :try_start_7
    iget-object v0, v1, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 2357
    .local v0, "numConfigs":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_e
    if-ge v4, v0, :cond_7e

    .line 2358
    iget-object v5, v1, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 2359
    .local v5, "user":I
    iget-object v6, v1, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/service/notification/ZenModeConfig;

    move-object v15, v6

    .line 2360
    .local v15, "config":Landroid/service/notification/ZenModeConfig;
    nop

    .line 2362
    invoke-virtual {v15}, Landroid/service/notification/ZenModeConfig;->isManualActive()Z

    move-result v8

    iget-boolean v9, v15, Landroid/service/notification/ZenModeConfig;->areChannelsBypassingDnd:Z

    const-string v11, ""

    .line 2367
    invoke-virtual {v15}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v6

    invoke-virtual {v6}, Landroid/service/notification/ZenPolicy;->toProto()[B

    move-result-object v13

    .line 2360
    const/16 v6, 0x2764

    const/4 v10, -0x1

    const/16 v12, 0x3e8

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, -0x1

    move v7, v5

    move-object/from16 v19, v15

    .end local v15    # "config":Landroid/service/notification/ZenModeConfig;
    .local v19, "config":Landroid/service/notification/ZenModeConfig;
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    invoke-static/range {v6 .. v17}, Lcom/android/internal/util/FrameworkStatsLog;->buildStatsEvent(IIZZILjava/lang/String;I[BIIII)Landroid/util/StatsEvent;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2372
    invoke-virtual/range {v19 .. v19}, Landroid/service/notification/ZenModeConfig;->isManualActive()Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 2373
    move-object/from16 v6, v19

    .end local v19    # "config":Landroid/service/notification/ZenModeConfig;
    .local v6, "config":Landroid/service/notification/ZenModeConfig;
    iget-object v7, v6, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    const/4 v8, 0x1

    invoke-direct {v1, v5, v7, v8, v2}, Lcom/android/server/notification/ZenModeHelper;->ruleToProtoLocked(ILandroid/service/notification/ZenModeConfig$ZenRule;ZLjava/util/List;)V

    goto :goto_5f

    .line 2379
    .end local v0    # "numConfigs":I
    .end local v4    # "i":I
    .end local v5    # "user":I
    .end local v6    # "config":Landroid/service/notification/ZenModeConfig;
    :catchall_5b
    move-exception v0

    goto :goto_81

    .line 2372
    .restart local v0    # "numConfigs":I
    .restart local v4    # "i":I
    .restart local v5    # "user":I
    .restart local v19    # "config":Landroid/service/notification/ZenModeConfig;
    :cond_5d
    move-object/from16 v6, v19

    .line 2375
    .end local v19    # "config":Landroid/service/notification/ZenModeConfig;
    .restart local v6    # "config":Landroid/service/notification/ZenModeConfig;
    :goto_5f
    iget-object v7, v6, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_69
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 2376
    .local v8, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    const/4 v9, 0x0

    invoke-direct {v1, v5, v8, v9, v2}, Lcom/android/server/notification/ZenModeHelper;->ruleToProtoLocked(ILandroid/service/notification/ZenModeConfig$ZenRule;ZLjava/util/List;)V

    .line 2377
    .end local v8    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    goto :goto_69

    .line 2375
    :cond_7a
    nop

    .line 2357
    .end local v5    # "user":I
    .end local v6    # "config":Landroid/service/notification/ZenModeConfig;
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_7e
    nop

    .line 2379
    .end local v0    # "numConfigs":I
    .end local v4    # "i":I
    monitor-exit v3

    .line 2380
    return-void

    .line 2379
    :goto_81
    monitor-exit v3
    :try_end_82
    .catchall {:try_start_7 .. :try_end_82} :catchall_5b

    throw v0
.end method

.method public readXml(Lcom/android/modules/utils/TypedXmlPullParser;ZI)V
    .registers 20
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p2, "forRestore"    # Z
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1648
    move-object/from16 v7, p0

    move/from16 v0, p3

    invoke-static/range {p1 .. p1}, Landroid/service/notification/ZenModeConfig;->readXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/service/notification/ZenModeConfig;

    move-result-object v8

    .line 1649
    .local v8, "config":Landroid/service/notification/ZenModeConfig;
    const-string/jumbo v1, "readXml"

    .line 1651
    .local v1, "reason":Ljava/lang/String;
    if-eqz v8, :cond_134

    .line 1652
    const/4 v2, 0x0

    if-eqz p2, :cond_1a

    .line 1653
    iput v0, v8, Landroid/service/notification/ZenModeConfig;->user:I

    .line 1654
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v3

    if-nez v3, :cond_1a

    .line 1655
    iput-object v2, v8, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1660
    :cond_1a
    const/4 v3, 0x1

    .line 1661
    .local v3, "allRulesDisabled":Z
    iget-object v4, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    sget-object v5, Landroid/service/notification/ZenModeConfig;->DEFAULT_RULE_IDS:Ljava/util/List;

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->containsAll(Ljava/util/Collection;)Z

    move-result v9

    .line 1664
    .local v9, "hasDefaultRules":Z
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v4

    if-eqz v4, :cond_30

    iget-object v4, v7, Lcom/android/server/notification/ZenModeHelper;->mClock:Ljava/time/Clock;

    invoke-virtual {v4}, Ljava/time/Clock;->millis()J

    move-result-wide v4

    goto :goto_34

    :cond_30
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    :goto_34
    move-wide v10, v4

    .line 1665
    .local v10, "time":J
    iget-object v4, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_88

    iget-object v4, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-lez v4, :cond_88

    .line 1666
    iget-object v4, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    nop

    if-eqz v12, :cond_86

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1667
    .local v12, "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz p2, :cond_62

    .line 1669
    iput-boolean v5, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->snoozing:Z

    .line 1670
    iput-object v2, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->condition:Landroid/service/notification/Condition;

    .line 1671
    iput-wide v10, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->creationTime:J

    .line 1674
    :cond_62
    iget-boolean v13, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    xor-int/2addr v13, v6

    and-int/2addr v3, v13

    .line 1678
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v13

    if-eqz v13, :cond_85

    iget v13, v8, Landroid/service/notification/ZenModeConfig;->version:I

    const/16 v14, 0xb

    if-ge v13, v14, :cond_85

    .line 1680
    invoke-virtual {v8}, Landroid/service/notification/ZenModeConfig;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v13

    .line 1681
    .local v13, "manualRulePolicy":Landroid/service/notification/ZenPolicy;
    iget-object v14, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-nez v14, :cond_7d

    .line 1682
    iput-object v13, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    goto :goto_85

    .line 1687
    :cond_7d
    iget-object v14, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1688
    invoke-virtual {v13, v14}, Landroid/service/notification/ZenPolicy;->overwrittenWith(Landroid/service/notification/ZenPolicy;)Landroid/service/notification/ZenPolicy;

    move-result-object v14

    iput-object v14, v12, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1691
    .end local v12    # "automaticRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v13    # "manualRulePolicy":Landroid/service/notification/ZenPolicy;
    :cond_85
    :goto_85
    goto :goto_4d

    .line 1666
    :cond_86
    move v12, v3

    goto :goto_89

    .line 1694
    :cond_88
    move v12, v3

    .end local v3    # "allRulesDisabled":Z
    .local v12, "allRulesDisabled":Z
    :goto_89
    const/16 v2, 0x8

    if-nez v9, :cond_cf

    if-eqz v12, :cond_cf

    if-nez p2, :cond_95

    iget v3, v8, Landroid/service/notification/ZenModeConfig;->version:I

    if-ge v3, v2, :cond_cf

    .line 1703
    :cond_95
    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    iput-object v3, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    .line 1704
    iget-object v3, v7, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bc

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1705
    .local v4, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v13, v8, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v14, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v13, v14, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1706
    .end local v4    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    goto :goto_a8

    .line 1707
    :cond_bc
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", reset to default rules"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v13, v1

    goto :goto_d0

    .line 1710
    :cond_cf
    move-object v13, v1

    .end local v1    # "reason":Ljava/lang/String;
    .local v13, "reason":Ljava/lang/String;
    :goto_d0
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v1

    if-eqz v1, :cond_e1

    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v1

    if-eqz v1, :cond_e1

    .line 1711
    iget-object v1, v7, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-static {v1, v8}, Landroid/service/notification/SystemZenRules;->maybeUpgradeRules(Landroid/content/Context;Landroid/service/notification/ZenModeConfig;)V

    .line 1715
    :cond_e1
    const/4 v1, -0x1

    if-ne v0, v1, :cond_e5

    goto :goto_e6

    :cond_e5
    move v5, v0

    :goto_e6
    move v14, v5

    .line 1716
    .end local p3    # "userId":I
    .local v14, "userId":I
    iget v0, v8, Landroid/service/notification/ZenModeConfig;->version:I

    if-ge v0, v2, :cond_f8

    .line 1717
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "show_zen_upgrade_notification"

    invoke-static {v0, v1, v6, v14}, Landroid/provider/Settings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    goto :goto_104

    .line 1721
    :cond_f8
    iget-object v0, v7, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "zen_settings_updated"

    invoke-static {v0, v1, v6, v14}, Landroid/provider/Settings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    .line 1725
    :goto_104
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-eqz v0, :cond_111

    if-eqz p2, :cond_111

    .line 1727
    iget-object v0, v8, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 1730
    :cond_111
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_11a

    const-string v0, "ZenModeHelper"

    invoke-static {v0, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1731
    :cond_11a
    iget-object v15, v7, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v15

    .line 1732
    nop

    .line 1733
    if-eqz p2, :cond_123

    const/4 v0, 0x6

    move v4, v0

    goto :goto_124

    :cond_123
    move v4, v6

    .line 1732
    :goto_124
    const/4 v3, 0x0

    const/16 v6, 0x3e8

    move-object/from16 v1, p0

    move-object v2, v8

    move-object v5, v13

    :try_start_12b
    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 1735
    monitor-exit v15

    move-object v1, v13

    goto :goto_135

    :catchall_131
    move-exception v0

    monitor-exit v15
    :try_end_133
    .catchall {:try_start_12b .. :try_end_133} :catchall_131

    throw v0

    .line 1651
    .end local v9    # "hasDefaultRules":Z
    .end local v10    # "time":J
    .end local v12    # "allRulesDisabled":Z
    .end local v13    # "reason":Ljava/lang/String;
    .end local v14    # "userId":I
    .restart local v1    # "reason":Ljava/lang/String;
    .restart local p3    # "userId":I
    :cond_134
    move v14, v0

    .line 1737
    .end local p3    # "userId":I
    .restart local v14    # "userId":I
    :goto_135
    return-void
.end method

.method public recordCaller(Lcom/android/server/notification/NotificationRecord;)V
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 270
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/ZenModeFiltering;->recordCall(Lcom/android/server/notification/NotificationRecord;)V

    .line 271
    return-void
.end method

.method removeAutomaticZenRule(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 16
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "origin"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "callingUid"    # I

    .line 798
    const-string/jumbo v0, "removeAutomaticZenRule"

    invoke-static {v0, p2}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 800
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 801
    :try_start_9
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_13

    monitor-exit v0

    return v2

    .line 826
    :catchall_10
    move-exception v1

    goto/16 :goto_c5

    .line 802
    :cond_13
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 803
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    move-object v10, v3

    .line 804
    .local v10, "ruleToRemove":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-nez v10, :cond_26

    monitor-exit v0

    return v2

    .line 805
    :cond_26
    invoke-virtual {p0, v10}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v2

    if-eqz v2, :cond_bd

    .line 806
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 807
    invoke-direct {p0, v1, v10, p2}, Lcom/android/server/notification/ZenModeHelper;->maybePreserveRemovedRule(Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig$ZenRule;I)V

    .line 808
    invoke-virtual {v10}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_81

    const-string v2, "android"

    .line 809
    invoke-virtual {v10}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    .line 810
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_50
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_72

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 811
    .local v3, "currRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_71

    .line 812
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_71

    .line 813
    goto :goto_72

    .line 815
    .end local v3    # "currRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_71
    goto :goto_50

    .line 816
    :cond_72
    :goto_72
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mRulesUidCache:Landroid/util/ArrayMap;

    invoke-virtual {v10}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v3

    iget v4, v1, Landroid/service/notification/ZenModeConfig;->user:I

    invoke-static {v3, v4}, Lcom/android/server/notification/ZenModeHelper;->getPackageUserKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 818
    :cond_81
    sget-boolean v2, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v2, :cond_a4

    const-string v2, "ZenModeHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "removeZenRule zenRule="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " reason="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    :cond_a4
    iget-object v2, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget v2, v2, Landroid/service/notification/ZenModeConfig;->user:I

    .line 824
    invoke-virtual {v10}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v3

    .line 823
    const/4 v4, 0x3

    invoke-direct {p0, v2, v3, p1, v4}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    .line 825
    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, v1

    move v5, p2

    move-object v6, p3

    move v9, p4

    invoke-direct/range {v3 .. v9}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    move-result v2

    monitor-exit v0

    return v2

    .line 820
    :cond_bd
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Cannot delete rules not owned by your condition provider"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "id":Ljava/lang/String;
    .end local p2    # "origin":I
    .end local p3    # "reason":Ljava/lang/String;
    .end local p4    # "callingUid":I
    throw v2

    .line 826
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v10    # "ruleToRemove":Landroid/service/notification/ZenModeConfig$ZenRule;
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "id":Ljava/lang/String;
    .restart local p2    # "origin":I
    .restart local p3    # "reason":Ljava/lang/String;
    .restart local p4    # "callingUid":I
    :goto_c5
    monitor-exit v0
    :try_end_c6
    .catchall {:try_start_9 .. :try_end_c6} :catchall_10

    throw v1
.end method

.method removeAutomaticZenRules(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "origin"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "callingUid"    # I

    .line 831
    const-string/jumbo v0, "removeAutomaticZenRules"

    invoke-static {v0, p2}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 833
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 834
    :try_start_9
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_13

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 854
    :catchall_10
    move-exception v1

    goto/16 :goto_87

    .line 835
    :cond_13
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 836
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_21
    if-ltz v2, :cond_4c

    .line 837
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 838
    .local v3, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-virtual {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 839
    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 840
    invoke-direct {p0, v1, v3, p2}, Lcom/android/server/notification/ZenModeHelper;->maybePreserveRemovedRule(Landroid/service/notification/ZenModeConfig;Landroid/service/notification/ZenModeConfig$ZenRule;I)V

    .line 836
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_49
    add-int/lit8 v2, v2, -0x1

    goto :goto_21

    :cond_4c
    nop

    .line 845
    .end local v2    # "i":I
    const/4 v2, 0x5

    if-ne p2, v2, :cond_7a

    .line 846
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .restart local v2    # "i":I
    :goto_58
    if-ltz v2, :cond_7a

    .line 847
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 848
    .restart local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-virtual {v3}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_77

    .line 849
    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->deletedRules:Landroid/util/ArrayMap;

    invoke-virtual {v4, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 846
    .end local v3    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_77
    add-int/lit8 v2, v2, -0x1

    goto :goto_58

    .line 853
    .end local v2    # "i":I
    :cond_7a
    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v1

    move v4, p2

    move-object v5, p3

    move v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    move-result v2

    monitor-exit v0

    return v2

    .line 854
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :goto_87
    monitor-exit v0
    :try_end_88
    .catchall {:try_start_9 .. :try_end_88} :catchall_10

    throw v1
.end method

.method public removeCallback(Lcom/android/server/notification/ZenModeHelper$Callback;)V
    .registers 3
    .param p1, "callback"    # Lcom/android/server/notification/ZenModeHelper$Callback;

    .line 288
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 289
    return-void
.end method

.method public requestFromListener(Landroid/content/ComponentName;IIZ)V
    .registers 14
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "filter"    # I
    .param p3, "callingUid"    # I
    .param p4, "fromSystemOrSystemUi"    # Z

    .line 389
    const/4 v0, -0x1

    invoke-static {p2, v0}, Landroid/app/NotificationManager;->zenModeFromInterruptionFilter(II)I

    move-result v8

    .line 390
    .local v8, "newZen":I
    if-eq v8, v0, :cond_3a

    .line 391
    nop

    .line 392
    if-eqz p4, :cond_d

    const/4 v0, 0x5

    :goto_b
    move v4, v0

    goto :goto_f

    :cond_d
    const/4 v0, 0x4

    goto :goto_b

    :goto_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "listener:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    const/4 v1, 0x0

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    goto :goto_23

    :cond_22
    move-object v2, v1

    :goto_23
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 394
    if-eqz p1, :cond_32

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_33

    :cond_32
    move-object v6, v1

    .line 391
    :goto_33
    const/4 v3, 0x0

    move-object v1, p0

    move v2, v8

    move v7, p3

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setManualZenMode(ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;I)V

    .line 397
    :cond_3a
    return-void
.end method

.method scheduleActivationBroadcast(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 8
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "ruleId"    # Ljava/lang/String;
    .param p4, "activated"    # Z
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    .line 1502
    nop

    .line 1503
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 1502
    const-wide/32 v1, 0x1265fc51

    invoke-static {v1, v2, p1, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1504
    if-eqz p4, :cond_12

    .line 1505
    const/4 v0, 0x4

    goto :goto_13

    .line 1506
    :cond_12
    const/4 v0, 0x5

    .line 1504
    :goto_13
    invoke-direct {p0, p2, p1, p3, v0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_1b

    .line 1508
    :cond_17
    const/4 v0, -0x1

    invoke-direct {p0, p2, p1, p3, v0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    .line 1511
    :goto_1b
    return-void
.end method

.method scheduleEnabledBroadcast(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "ruleId"    # Ljava/lang/String;
    .param p4, "enabled"    # Z

    .line 1515
    if-eqz p4, :cond_4

    .line 1516
    const/4 v0, 0x1

    goto :goto_5

    .line 1517
    :cond_4
    const/4 v0, 0x2

    .line 1515
    :goto_5
    invoke-direct {p0, p2, p1, p3, v0}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    .line 1518
    return-void
.end method

.method setAutomaticZenRuleState(Landroid/net/Uri;Landroid/service/notification/Condition;II)V
    .registers 14
    .param p1, "ruleDefinition"    # Landroid/net/Uri;
    .param p2, "condition"    # Landroid/service/notification/Condition;
    .param p3, "origin"    # I
    .param p4, "callingUid"    # I

    .line 920
    const-string/jumbo v0, "setAutomaticZenRuleState"

    invoke-static {v0, p3}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 922
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 923
    :try_start_9
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_11

    monitor-exit v0

    return-void

    .line 935
    :catchall_f
    move-exception v1

    goto :goto_47

    .line 924
    :cond_11
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 926
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    invoke-static {v1, p1, p2}, Lcom/android/server/notification/ZenModeHelper;->findMatchingRules(Landroid/service/notification/ZenModeConfig;Landroid/net/Uri;Landroid/service/notification/Condition;)Ljava/util/List;

    move-result-object v2

    move-object v8, v2

    .line 927
    .local v8, "matchingRules":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 928
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_28
    if-ltz v2, :cond_3c

    .line 929
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-virtual {p0, v3}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v3

    if-nez v3, :cond_39

    .line 930
    invoke-interface {v8, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 928
    :cond_39
    add-int/lit8 v2, v2, -0x1

    goto :goto_28

    .line 934
    .end local v2    # "i":I
    :cond_3c
    move-object v2, p0

    move-object v3, v1

    move-object v4, v8

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setAutomaticZenRuleStateLocked(Landroid/service/notification/ZenModeConfig;Ljava/util/List;Landroid/service/notification/Condition;II)V

    .line 935
    .end local v8    # "matchingRules":Ljava/util/List;, "Ljava/util/List<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    monitor-exit v0

    .line 936
    return-void

    .line 935
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_9 .. :try_end_48} :catchall_f

    throw v1
.end method

.method setAutomaticZenRuleState(Ljava/lang/String;Landroid/service/notification/Condition;II)V
    .registers 15
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "condition"    # Landroid/service/notification/Condition;
    .param p3, "origin"    # I
    .param p4, "callingUid"    # I

    .line 898
    const-string/jumbo v0, "setAutomaticZenRuleState"

    invoke-static {v0, p3}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 900
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 901
    :try_start_9
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_11

    monitor-exit v0

    return-void

    .line 915
    :catchall_f
    move-exception v1

    goto :goto_4f

    .line 903
    :cond_11
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 904
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    move-object v8, v2

    .line 905
    .local v8, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 906
    if-eqz v8, :cond_4d

    invoke-virtual {p0, v8}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 907
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move-object v2, p0

    move-object v3, v1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setAutomaticZenRuleStateLocked(Landroid/service/notification/ZenModeConfig;Ljava/util/List;Landroid/service/notification/Condition;II)V

    goto :goto_4d

    .line 911
    :cond_3b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v2

    .line 912
    .local v9, "rules":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 913
    move-object v2, p0

    move-object v3, v1

    move-object v4, v9

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setAutomaticZenRuleStateLocked(Landroid/service/notification/ZenModeConfig;Ljava/util/List;Landroid/service/notification/Condition;II)V

    .line 915
    .end local v8    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v9    # "rules":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/service/notification/ZenModeConfig$ZenRule;>;"
    :cond_4d
    :goto_4d
    monitor-exit v0

    .line 916
    return-void

    .line 915
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_9 .. :try_end_50} :catchall_f

    throw v1
.end method

.method setConfig(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)V
    .registers 8
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;
    .param p2, "triggeringComponent"    # Landroid/content/ComponentName;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "callingUid"    # I

    .line 1881
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1882
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 1883
    monitor-exit v0

    .line 1884
    return-void

    .line 1883
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method setDeviceEffectsApplier(Landroid/service/notification/DeviceEffectsApplier;)V
    .registers 5
    .param p1, "deviceEffectsApplier"    # Landroid/service/notification/DeviceEffectsApplier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 322
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 323
    return-void

    .line 325
    :cond_7
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_a
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mDeviceEffectsApplier:Landroid/service/notification/DeviceEffectsApplier;

    if-nez v1, :cond_18

    .line 329
    iput-object p1, p0, Lcom/android/server/notification/ZenModeHelper;->mDeviceEffectsApplier:Landroid/service/notification/DeviceEffectsApplier;

    .line 330
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_16

    .line 331
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/notification/ZenModeHelper;->applyConsolidatedDeviceEffects(I)V

    .line 332
    return-void

    .line 330
    :catchall_16
    move-exception v1

    goto :goto_20

    .line 327
    :cond_18
    :try_start_18
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Already set up a DeviceEffectsApplier!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "deviceEffectsApplier":Landroid/service/notification/DeviceEffectsApplier;
    throw v1

    .line 330
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "deviceEffectsApplier":Landroid/service/notification/DeviceEffectsApplier;
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_16

    throw v1
.end method

.method setManualZenMode(ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;I)V
    .registers 15
    .param p1, "zenMode"    # I
    .param p2, "conditionId"    # Landroid/net/Uri;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "caller"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "callingUid"    # I

    .line 1522
    const/4 v6, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setManualZenMode(ILandroid/net/Uri;ILjava/lang/String;Ljava/lang/String;ZI)V

    .line 1524
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "show_zen_settings_suggestion"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1526
    return-void
.end method

.method public setManualZenRuleDeviceEffects(Landroid/service/notification/ZenDeviceEffects;ILjava/lang/String;I)V
    .registers 14
    .param p1, "deviceEffects"    # Landroid/service/notification/ZenDeviceEffects;
    .param p2, "origin"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "callingUid"    # I

    .line 1584
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1585
    return-void

    .line 1588
    :cond_7
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1589
    :try_start_a
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_12

    monitor-exit v0

    return-void

    .line 1598
    :catchall_10
    move-exception v1

    goto :goto_59

    .line 1590
    :cond_12
    sget-boolean v1, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v1, :cond_3d

    const-string v1, "ZenModeHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateManualRule "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " reason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " callingUid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1593
    :cond_3d
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 1595
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    const-string v3, "android"

    iput-object v3, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    .line 1596
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig;->manualRule:Landroid/service/notification/ZenModeConfig$ZenRule;

    iput-object p1, v2, Landroid/service/notification/ZenModeConfig$ZenRule;->zenDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 1597
    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, v1

    move v4, p2

    move-object v5, p3

    move v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    .line 1598
    monitor-exit v0

    .line 1599
    return-void

    .line 1598
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    :goto_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_a .. :try_end_5a} :catchall_10

    throw v1
.end method

.method public setNotificationPolicy(Landroid/app/NotificationManager$Policy;II)V
    .registers 12
    .param p1, "policy"    # Landroid/app/NotificationManager$Policy;
    .param p2, "origin"    # I
    .param p3, "callingUid"    # I

    .line 1770
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1771
    if-eqz p1, :cond_9

    :try_start_5
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_b

    :cond_9
    goto/16 :goto_84

    .line 1772
    :cond_b
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 1773
    .local v1, "newConfig":Landroid/service/notification/ZenModeConfig;
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v2

    if-eqz v2, :cond_73

    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v2

    if-nez v2, :cond_73

    .line 1776
    nop

    .line 1777
    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->toNotificationPolicy()Landroid/app/NotificationManager$Policy;

    move-result-object v2

    .line 1776
    invoke-static {v2}, Landroid/service/notification/ZenAdapters;->notificationPolicyToZenPolicy(Landroid/app/NotificationManager$Policy;)Landroid/service/notification/ZenPolicy;

    move-result-object v2

    .line 1778
    .local v2, "previousPolicy":Landroid/service/notification/ZenPolicy;
    invoke-static {p1}, Landroid/service/notification/ZenAdapters;->notificationPolicyToZenPolicy(Landroid/app/NotificationManager$Policy;)Landroid/service/notification/ZenPolicy;

    move-result-object v3

    .line 1780
    .local v3, "newPolicy":Landroid/service/notification/ZenPolicy;
    invoke-virtual {v1, p1}, Landroid/service/notification/ZenModeConfig;->applyNotificationPolicy(Landroid/app/NotificationManager$Policy;)V

    .line 1782
    invoke-virtual {v2, v3}, Landroid/service/notification/ZenPolicy;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_72

    .line 1783
    iget-object v4, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_72

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1784
    .local v5, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {v5}, Landroid/service/notification/SystemZenRules;->isSystemOwnedRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v6

    if-nez v6, :cond_71

    iget v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenMode:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_71

    iget-object v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    if-eqz v6, :cond_6f

    iget-object v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1786
    invoke-virtual {v6, v2}, Landroid/service/notification/ZenPolicy;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6f

    iget-object v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1787
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->getDefaultZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/service/notification/ZenPolicy;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_71

    goto :goto_6f

    .line 1796
    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v2    # "previousPolicy":Landroid/service/notification/ZenPolicy;
    .end local v3    # "newPolicy":Landroid/service/notification/ZenPolicy;
    .end local v5    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :catchall_6d
    move-exception v1

    goto :goto_86

    .line 1788
    .restart local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .restart local v2    # "previousPolicy":Landroid/service/notification/ZenPolicy;
    .restart local v3    # "newPolicy":Landroid/service/notification/ZenPolicy;
    .restart local v5    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_6f
    :goto_6f
    iput-object v3, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicy:Landroid/service/notification/ZenPolicy;

    .line 1790
    .end local v5    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_71
    goto :goto_3d

    .line 1792
    .end local v2    # "previousPolicy":Landroid/service/notification/ZenPolicy;
    .end local v3    # "newPolicy":Landroid/service/notification/ZenPolicy;
    :cond_72
    goto :goto_76

    .line 1793
    :cond_73
    invoke-virtual {v1, p1}, Landroid/service/notification/ZenModeConfig;->applyNotificationPolicy(Landroid/app/NotificationManager$Policy;)V

    .line 1795
    :goto_76
    const-string/jumbo v6, "setNotificationPolicy"

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, v1

    move v5, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 1796
    nop

    .end local v1    # "newConfig":Landroid/service/notification/ZenModeConfig;
    monitor-exit v0

    .line 1797
    return-void

    .line 1771
    :goto_84
    monitor-exit v0

    return-void

    .line 1796
    :goto_86
    monitor-exit v0
    :try_end_87
    .catchall {:try_start_5 .. :try_end_87} :catchall_6d

    throw v1
.end method

.method setPriorityOnlyDndExemptPackages([Ljava/lang/String;)V
    .registers 2
    .param p1, "packages"    # [Ljava/lang/String;

    .line 357
    iput-object p1, p0, Lcom/android/server/notification/ZenModeHelper;->mPriorityOnlyDndExemptPackages:[Ljava/lang/String;

    .line 358
    return-void
.end method

.method public setSuppressedEffects(J)V
    .registers 5
    .param p1, "suppressedEffects"    # J

    .line 400
    iget-wide v0, p0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_7

    return-void

    .line 401
    :cond_7
    iput-wide p1, p0, Lcom/android/server/notification/ZenModeHelper;->mSuppressedEffects:J

    .line 402
    invoke-virtual {p0}, Lcom/android/server/notification/ZenModeHelper;->applyRestrictions()V

    .line 403
    return-void
.end method

.method protected setZenModeSetting(I)V
    .registers 5
    .param p1, "zen"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1982
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "zen_mode"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1983
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const-string/jumbo v1, "updated setting"

    invoke-static {v0, v1}, Lcom/android/server/notification/ZenLog;->traceSetZenMode(ILjava/lang/String;)V

    .line 1985
    invoke-direct {p0, p1}, Lcom/android/server/notification/ZenModeHelper;->showZenUpgradeNotification(I)V

    .line 1986
    return-void
.end method

.method public shouldIntercept(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 6
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 278
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 279
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mFiltering:Lcom/android/server/notification/ZenModeFiltering;

    iget v2, p0, Lcom/android/server/notification/ZenModeHelper;->mZenMode:I

    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConsolidatedPolicy:Landroid/app/NotificationManager$Policy;

    invoke-virtual {v1, v2, v3, p1}, Lcom/android/server/notification/ZenModeFiltering;->shouldIntercept(ILandroid/app/NotificationManager$Policy;Lcom/android/server/notification/NotificationRecord;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 280
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 252
    const-string v0, "ZenModeHelper"

    return-object v0
.end method

.method public updateAutomaticZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;ILjava/lang/String;I)Z
    .registers 23
    .param p1, "ruleId"    # Ljava/lang/String;
    .param p2, "automaticZenRule"    # Landroid/app/AutomaticZenRule;
    .param p3, "origin"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "callingUid"    # I

    .line 556
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    const-string/jumbo v0, "updateAutomaticZenRule"

    move/from16 v10, p3

    invoke-static {v0, v10}, Lcom/android/server/notification/ZenModeHelper;->requirePublicOrigin(Ljava/lang/String;I)V

    .line 557
    if-eqz v9, :cond_d1

    .line 560
    iget-object v11, v8, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v11

    .line 561
    :try_start_11
    iget-object v0, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v0, :cond_1f

    monitor-exit v11

    const/4 v0, 0x0

    return v0

    .line 591
    :catchall_18
    move-exception v0

    move-object/from16 v12, p2

    :goto_1b
    move-object/from16 v13, p4

    goto/16 :goto_cf

    .line 562
    :cond_1f
    sget-boolean v0, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v0, :cond_4c

    .line 563
    const-string v0, "ZenModeHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateAutomaticZenRule zenRule="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_30
    .catchall {:try_start_11 .. :try_end_30} :catchall_18

    move-object/from16 v12, p2

    :try_start_32
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " reason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_4a

    move-object/from16 v13, p4

    :try_start_3c
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_50

    .line 591
    :catchall_47
    move-exception v0

    goto/16 :goto_cf

    :catchall_4a
    move-exception v0

    goto :goto_1b

    .line 562
    :cond_4c
    move-object/from16 v12, p2

    move-object/from16 v13, p4

    .line 566
    :goto_50
    iget-object v0, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v0, v0, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v0, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 567
    .local v0, "oldRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v0, :cond_c7

    invoke-virtual {v8, v0}, Lcom/android/server/notification/ZenModeHelper;->canManageAutomaticZenRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v1

    if-eqz v1, :cond_c7

    .line 571
    iget-object v1, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    move-object v14, v1

    .line 572
    .local v14, "newConfig":Landroid/service/notification/ZenModeConfig;
    iget-object v1, v14, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v1, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/service/notification/ZenModeConfig$ZenRule;

    move-object v15, v1

    .line 573
    .local v15, "newRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v1

    const/4 v7, 0x1

    if-nez v1, :cond_9b

    .line 574
    iget-boolean v1, v15, Landroid/service/notification/ZenModeConfig$ZenRule;->enabled:Z

    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v2

    if-eq v1, v2, :cond_9b

    .line 575
    iget-object v1, v8, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    iget v1, v1, Landroid/service/notification/ZenModeConfig;->user:I

    invoke-virtual {v15}, Landroid/service/notification/ZenModeConfig$ZenRule;->getPkg()Ljava/lang/String;

    move-result-object v2

    .line 576
    invoke-virtual/range {p2 .. p2}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_97

    .line 577
    move v3, v7

    goto :goto_98

    .line 578
    :cond_97
    const/4 v3, 0x2

    .line 575
    :goto_98
    invoke-direct {v8, v1, v2, v9, v3}, Lcom/android/server/notification/ZenModeHelper;->dispatchOnAutomaticRuleStatusChanged(ILjava/lang/String;Ljava/lang/String;I)V

    .line 582
    :cond_9b
    iget-object v2, v15, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object v4, v15

    move/from16 v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/notification/ZenModeHelper;->populateZenRule(Ljava/lang/String;Landroid/app/AutomaticZenRule;Landroid/service/notification/ZenModeConfig$ZenRule;IZ)Z

    move-result v1

    move/from16 v16, v1

    .line 584
    .local v16, "updated":Z
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v1

    if-eqz v1, :cond_b5

    if-nez v16, :cond_b5

    .line 587
    monitor-exit v11

    return v7

    .line 589
    :cond_b5
    iget-object v5, v15, Landroid/service/notification/ZenModeConfig$ZenRule;->component:Landroid/content/ComponentName;

    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-object v2, v14

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;ILjava/lang/String;Landroid/content/ComponentName;ZI)Z

    move-result v1

    monitor-exit v11

    return v1

    .line 568
    .end local v14    # "newConfig":Landroid/service/notification/ZenModeConfig;
    .end local v15    # "newRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v16    # "updated":Z
    :cond_c7
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Cannot update rules not owned by your condition provider"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .end local p1    # "ruleId":Ljava/lang/String;
    .end local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .end local p3    # "origin":I
    .end local p4    # "reason":Ljava/lang/String;
    .end local p5    # "callingUid":I
    throw v1

    .line 591
    .end local v0    # "oldRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .restart local p0    # "this":Lcom/android/server/notification/ZenModeHelper;
    .restart local p1    # "ruleId":Ljava/lang/String;
    .restart local p2    # "automaticZenRule":Landroid/app/AutomaticZenRule;
    .restart local p3    # "origin":I
    .restart local p4    # "reason":Ljava/lang/String;
    .restart local p5    # "callingUid":I
    :goto_cf
    monitor-exit v11
    :try_end_d0
    .catchall {:try_start_3c .. :try_end_d0} :catchall_47

    throw v0

    .line 558
    :cond_d1
    move-object/from16 v12, p2

    move-object/from16 v13, p4

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "ruleId cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method updateZenRulesOnLocaleChange()V
    .registers 10

    .line 1039
    invoke-direct {p0}, Lcom/android/server/notification/ZenModeHelper;->updateDefaultConfigAutomaticRules()V

    .line 1040
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1041
    :try_start_6
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    if-nez v1, :cond_f

    .line 1042
    monitor-exit v0

    return-void

    .line 1073
    :catchall_c
    move-exception v1

    goto/16 :goto_bd

    .line 1044
    :cond_f
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfig:Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v1}, Landroid/service/notification/ZenModeConfig;->copy()Landroid/service/notification/ZenModeConfig;

    move-result-object v1

    .line 1045
    .local v1, "config":Landroid/service/notification/ZenModeConfig;
    const/4 v2, 0x0

    .line 1046
    .local v2, "updated":Z
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mDefaultConfig:Landroid/service/notification/ZenModeConfig;

    iget-object v3, v3, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_22
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1047
    .local v4, "defaultRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    iget-object v5, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    iget-object v6, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1050
    .local v5, "currRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    if-eqz v5, :cond_79

    iget-boolean v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->modified:Z

    if-nez v6, :cond_79

    iget v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->zenPolicyUserModifiedFields:I

    and-int/lit8 v6, v6, 0x1

    if-nez v6, :cond_79

    iget-object v6, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    iget-object v7, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 1053
    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_79

    .line 1054
    sget-boolean v6, Lcom/android/server/notification/ZenModeHelper;->DEBUG:Z

    if-eqz v6, :cond_74

    .line 1055
    const-string v6, "ZenModeHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Locale change - updating default zen rule name from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    :cond_74
    iget-object v6, v4, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    iput-object v6, v5, Landroid/service/notification/ZenModeConfig$ZenRule;->name:Ljava/lang/String;

    .line 1059
    const/4 v2, 0x1

    .line 1061
    .end local v4    # "defaultRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    .end local v5    # "currRule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_79
    goto :goto_22

    .line 1062
    :cond_7a
    invoke-static {}, Landroid/app/Flags;->modesApi()Z

    move-result v3

    if-eqz v3, :cond_ac

    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v3

    if-eqz v3, :cond_ac

    .line 1063
    iget-object v3, v1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_90
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_aa

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 1064
    .local v4, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {v4}, Landroid/service/notification/SystemZenRules;->isSystemOwnedRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v5

    if-eqz v5, :cond_a9

    .line 1065
    iget-object v5, p0, Lcom/android/server/notification/ZenModeHelper;->mContext:Landroid/content/Context;

    invoke-static {v5, v4}, Landroid/service/notification/SystemZenRules;->updateTriggerDescription(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v5

    or-int/2addr v2, v5

    .line 1067
    .end local v4    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_a9
    goto :goto_90

    .line 1063
    :cond_aa
    move v8, v2

    goto :goto_ad

    .line 1069
    :cond_ac
    move v8, v2

    .end local v2    # "updated":Z
    .local v8, "updated":Z
    :goto_ad
    if-eqz v8, :cond_bb

    .line 1070
    const-string/jumbo v6, "updateZenRulesOnLocaleChange"

    const/16 v7, 0x3e8

    const/4 v4, 0x0

    const/4 v5, 0x5

    move-object v2, p0

    move-object v3, v1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/notification/ZenModeHelper;->setConfigLocked(Landroid/service/notification/ZenModeConfig;Landroid/content/ComponentName;ILjava/lang/String;I)Z

    .line 1073
    .end local v1    # "config":Landroid/service/notification/ZenModeConfig;
    .end local v8    # "updated":Z
    :cond_bb
    monitor-exit v0

    .line 1074
    return-void

    .line 1073
    :goto_bd
    monitor-exit v0
    :try_end_be
    .catchall {:try_start_6 .. :try_end_be} :catchall_c

    throw v1
.end method

.method public writeXml(Lcom/android/modules/utils/TypedXmlSerializer;ZLjava/lang/Integer;I)V
    .registers 9
    .param p1, "out"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .param p2, "forBackup"    # Z
    .param p3, "version"    # Ljava/lang/Integer;
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1741
    iget-object v0, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigsArrayLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1742
    :try_start_3
    iget-object v1, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .line 1743
    .local v1, "n":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_27

    .line 1744
    if-eqz p2, :cond_19

    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    if-eq v3, p4, :cond_19

    .line 1745
    goto :goto_24

    .line 1749
    .end local v1    # "n":I
    .end local v2    # "i":I
    :catchall_17
    move-exception v1

    goto :goto_2a

    .line 1747
    .restart local v1    # "n":I
    .restart local v2    # "i":I
    :cond_19
    iget-object v3, p0, Lcom/android/server/notification/ZenModeHelper;->mConfigs:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/service/notification/ZenModeConfig;

    invoke-virtual {v3, p1, p3, p2}, Landroid/service/notification/ZenModeConfig;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;Ljava/lang/Integer;Z)V

    .line 1743
    :goto_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_27
    nop

    .line 1749
    .end local v1    # "n":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 1750
    return-void

    .line 1749
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_17

    throw v1
.end method
