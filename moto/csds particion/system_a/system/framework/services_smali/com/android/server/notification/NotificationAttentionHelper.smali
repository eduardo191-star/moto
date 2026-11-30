.class public final Lcom/android/server/notification/NotificationAttentionHelper;
.super Ljava/lang/Object;
.source "NotificationAttentionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;,
        Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;,
        Lcom/android/server/notification/NotificationAttentionHelper$StrategyPerApp;,
        Lcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;,
        Lcom/android/server/notification/NotificationAttentionHelper$StrategyAvalanche;,
        Lcom/android/server/notification/NotificationAttentionHelper$Signals;
    }
.end annotation


# static fields
.field static final DEBUG:Z

.field static final DEBUG_INTERRUPTIVENESS:Z

.field private static final DEFAULT_NOTIFICATION_COOLDOWN_ALL:I = 0x1

.field private static final DEFAULT_NOTIFICATION_COOLDOWN_ENABLED:I = 0x1

.field private static final DEFAULT_NOTIFICATION_COOLDOWN_ENABLED_FOR_WORK:I = 0x1

.field private static final DEFAULT_NOTIFICATION_COOLDOWN_VIBRATE_UNLOCKED:I = 0x0

.field private static final DEFAULT_VOLUME:F = 1.0f

.field static final NOTIFICATION_AVALANCHE_TRIGGER_EXTRAS:Ljava/util/Map;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field static final NOTIFICATION_AVALANCHE_TRIGGER_INTENTS:Ljava/util/Set;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "NotifAttentionHelper"


# instance fields
.field private mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private mAttentionLight:Lcom/android/server/lights/LogicalLight;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mCallNotificationToken:Landroid/os/Binder;

.field private mCallState:I

.field private final mContext:Landroid/content/Context;

.field private mCurrentWorkProfileId:I

.field private mDisableNotificationEffects:Z

.field private final mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

.field mHasLight:Z

.field private final mInCallNotificationAudioAttributes:Landroid/media/AudioAttributes;

.field private final mInCallNotificationUri:Landroid/net/Uri;

.field private final mInCallNotificationVolume:F

.field private mInCallStateOffHook:Z

.field private final mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mIsAutomotive:Z

.field private mKeyguardManager:Landroid/app/KeyguardManager;

.field mLights:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

.field private mNotificationCooldownApplyToAll:Z

.field private mNotificationCooldownEnabled:Z

.field private mNotificationCooldownForWorkEnabled:Z

.field private mNotificationCooldownVibrateUnlocked:Z

.field private mNotificationEffectsEnabledForAutomotive:Z

.field private mNotificationLight:Lcom/android/server/lights/LogicalLight;

.field private mNotificationPulseEnabled:Z

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private mScreenOn:Z

.field private final mSettingsObserver:Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;

.field private mSoundNotificationKey:Ljava/lang/String;

.field private final mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

.field private mSystemReady:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUm:Landroid/os/UserManager;

.field private final mUsageStats:Lcom/android/server/notification/NotificationUsageStats;

.field private final mUseAttentionLight:Z

.field private mUserPresent:Z

.field private mVibrateNotificationKey:Ljava/lang/String;

.field private mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

.field private final mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;


# direct methods
.method public static synthetic $r8$lambda$5Nu20XY6rJFYF_iVI639OcBJ3oY(Lcom/android/server/notification/NotificationAttentionHelper;Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/NotificationAttentionHelper;->lambda$playVibration$2(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Iz88x8jp_noEevx93pnHWSbmbDc(Lcom/android/server/notification/NotificationAttentionHelper;Lcom/android/server/notification/NotificationRecord;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->lambda$createPolitenessStrategy$1(Lcom/android/server/notification/NotificationRecord;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAudioManager(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/media/AudioManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/os/Binder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallNotificationToken:Landroid/os/Binder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallState(Lcom/android/server/notification/NotificationAttentionHelper;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInCallNotificationAudioAttributes(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/media/AudioAttributes;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationAudioAttributes:Landroid/media/AudioAttributes;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInCallNotificationUri(Lcom/android/server/notification/NotificationAttentionHelper;)Landroid/net/Uri;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationUri:Landroid/net/Uri;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInCallNotificationVolume(Lcom/android/server/notification/NotificationAttentionHelper;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationVolume:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationLight(Lcom/android/server/notification/NotificationAttentionHelper;)Lcom/android/server/lights/LogicalLight;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationPulseEnabled(Lcom/android/server/notification/NotificationAttentionHelper;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCallNotificationToken(Lcom/android/server/notification/NotificationAttentionHelper;Landroid/os/Binder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallNotificationToken:Landroid/os/Binder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCallState(Lcom/android/server/notification/NotificationAttentionHelper;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmInCallStateOffHook(Lcom/android/server/notification/NotificationAttentionHelper;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallStateOffHook:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNotificationPulseEnabled(Lcom/android/server/notification/NotificationAttentionHelper;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScreenOn(Lcom/android/server/notification/NotificationAttentionHelper;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mScreenOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUserPresent(Lcom/android/server/notification/NotificationAttentionHelper;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mUserPresent:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadUserSettings(Lcom/android/server/notification/NotificationAttentionHelper;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->loadUserSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcallStateToString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->callStateToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 6

    .line 96
    const-string v0, "NotifAttentionHelper"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    .line 97
    const-string v0, "debug.notification.interruptiveness"

    const/4 v1, 0x0

    .line 117
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 97
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG_INTERRUPTIVENESS:Z

    .line 108
    const-string v0, "android.intent.action.AIRPLANE_MODE"

    const-string v1, "android.intent.action.BOOT_COMPLETED"

    const-string v3, "android.intent.action.USER_SWITCHED"

    const-string v4, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    invoke-static {v0, v1, v3, v4}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/android/server/notification/NotificationAttentionHelper;->NOTIFICATION_AVALANCHE_TRIGGER_INTENTS:Ljava/util/Set;

    .line 116
    new-instance v1, Landroid/util/Pair;

    .line 117
    const-string/jumbo v3, "state"

    invoke-direct {v1, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Landroid/util/Pair;

    .line 118
    const-string v5, "android.intent.extra.QUIET_MODE"

    invoke-direct {v3, v5, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 116
    invoke-static {v0, v1, v4, v3}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/server/notification/NotificationAttentionHelper;->NOTIFICATION_AVALANCHE_TRIGGER_EXTRAS:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/lights/LightsManager;Landroid/view/accessibility/AccessibilityManager;Landroid/content/pm/PackageManager;Landroid/os/UserManager;Lcom/android/server/notification/NotificationUsageStats;Lcom/android/server/notification/NotificationManagerPrivate;Lcom/android/server/notification/ZenModeHelper;Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;)V
    .registers 26
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "lightsManager"    # Lcom/android/server/lights/LightsManager;
    .param p3, "accessibilityManager"    # Landroid/view/accessibility/AccessibilityManager;
    .param p4, "packageManager"    # Landroid/content/pm/PackageManager;
    .param p5, "userManager"    # Landroid/os/UserManager;
    .param p6, "usageStats"    # Lcom/android/server/notification/NotificationUsageStats;
    .param p7, "notificationManagerPrivate"    # Lcom/android/server/notification/NotificationManagerPrivate;
    .param p8, "zenModeHelper"    # Lcom/android/server/notification/ZenModeHelper;
    .param p9, "flagResolver"    # Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    .line 173
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    .line 151
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallStateOffHook:Z

    .line 152
    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mScreenOn:Z

    .line 153
    iput-boolean v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUserPresent:Z

    .line 158
    const/4 v5, 0x0

    iput-object v5, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallNotificationToken:Landroid/os/Binder;

    .line 167
    const/16 v6, -0x2710

    iput v6, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mCurrentWorkProfileId:I

    .line 1586
    new-instance v6, Lcom/android/server/notification/NotificationAttentionHelper$3;

    invoke-direct {v6, v0}, Lcom/android/server/notification/NotificationAttentionHelper$3;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;)V

    iput-object v6, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 174
    iput-object v1, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    .line 175
    move-object/from16 v6, p4

    iput-object v6, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 176
    const-class v7, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/TelephonyManager;

    iput-object v7, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 177
    move-object/from16 v7, p3

    iput-object v7, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    .line 178
    move-object/from16 v8, p5

    iput-object v8, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUm:Landroid/os/UserManager;

    .line 179
    move-object/from16 v9, p7

    iput-object v9, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

    .line 180
    move-object/from16 v10, p6

    iput-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUsageStats:Lcom/android/server/notification/NotificationUsageStats;

    .line 181
    move-object/from16 v11, p8

    iput-object v11, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    .line 182
    move-object/from16 v12, p9

    iput-object v12, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    .line 184
    new-instance v13, Lcom/android/server/notification/VibratorHelper;

    invoke-direct {v13, v1}, Lcom/android/server/notification/VibratorHelper;-><init>(Landroid/content/Context;)V

    iput-object v13, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    .line 186
    const/4 v13, 0x4

    invoke-virtual {v2, v13}, Lcom/android/server/lights/LightsManager;->getLight(I)Lcom/android/server/lights/LogicalLight;

    move-result-object v14

    iput-object v14, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    .line 187
    const/4 v14, 0x5

    invoke-virtual {v2, v14}, Lcom/android/server/lights/LightsManager;->getLight(I)Lcom/android/server/lights/LogicalLight;

    move-result-object v14

    iput-object v14, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAttentionLight:Lcom/android/server/lights/LogicalLight;

    .line 189
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    .line 190
    .local v14, "resources":Landroid/content/res/Resources;
    const v15, 0x111026b

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v15

    iput-boolean v15, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUseAttentionLight:Z

    .line 191
    nop

    .line 192
    const v15, 0x11101b2

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v15

    iput-boolean v15, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mHasLight:Z

    .line 198
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    const-string v5, "device_provisioned"

    invoke-static {v15, v5, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_88

    .line 200
    iput-boolean v4, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mDisableNotificationEffects:Z

    .line 203
    :cond_88
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file://"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    const v4, 0x1040278

    invoke-virtual {v14, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 203
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationUri:Landroid/net/Uri;

    .line 205
    new-instance v3, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v3}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 206
    invoke-virtual {v3, v13}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 207
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    .line 208
    invoke-virtual {v3}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    iput-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationAudioAttributes:Landroid/media/AudioAttributes;

    .line 209
    const v3, 0x10500d7

    invoke-virtual {v14, v3}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v3

    iput v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallNotificationVolume:F

    .line 211
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotifications()Z

    .line 214
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    .line 217
    new-instance v3, Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;

    invoke-direct {v3, v0}, Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;)V

    iput-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mSettingsObserver:Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;

    .line 218
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->loadUserSettings()V

    .line 219
    return-void
.end method

.method private static callStateToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "state"    # I

    .line 988
    packed-switch p0, :pswitch_data_1e

    .line 992
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CALL_STATE_UNKNOWN_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 991
    :pswitch_15
    const-string v0, "CALL_STATE_OFFHOOK"

    return-object v0

    .line 990
    :pswitch_18
    const-string v0, "CALL_STATE_RINGING"

    return-object v0

    .line 989
    :pswitch_1b
    const-string v0, "CALL_STATE_IDLE"

    return-object v0

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private clearLightsLocked()V
    .registers 2

    .line 838
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 839
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->updateLightsLocked()V

    .line 840
    return-void
.end method

.method private createPolitenessStrategy()Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;
    .registers 9

    .line 222
    invoke-static {}, Lcom/android/server/notification/Flags;->crossAppPoliteNotifications()Z

    .line 241
    new-instance v7, Lcom/android/server/notification/NotificationAttentionHelper$StrategyPerApp;

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v1, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->NOTIF_COOLDOWN_T1:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    .line 242
    invoke-interface {v0, v1}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->getIntValue(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)I

    move-result v1

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v2, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->NOTIF_COOLDOWN_T2:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    .line 243
    invoke-interface {v0, v2}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->getIntValue(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)I

    move-result v2

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v3, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->NOTIF_VOLUME1:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    .line 244
    invoke-interface {v0, v3}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->getIntValue(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)I

    move-result v3

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v4, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->NOTIF_VOLUME2:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    .line 245
    invoke-interface {v0, v4}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->getIntValue(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)I

    move-result v4

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mFlagResolver:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;

    sget-object v5, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$NotificationFlags;->NOTIF_COOLDOWN_COUNTER_RESET:Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;

    .line 246
    invoke-interface {v0, v5}, Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$FlagResolver;->getIntValue(Lcom/android/internal/config/sysui/SystemUiSystemPropertiesFlags$Flag;)I

    move-result v5

    new-instance v6, Lcom/android/server/notification/NotificationAttentionHelper$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/android/server/notification/NotificationAttentionHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;)V

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/server/notification/NotificationAttentionHelper$StrategyPerApp;-><init>(IIIIILcom/android/server/notification/NotificationAttentionHelper$ExemptionProvider;)V

    .line 241
    return-object v7
.end method

.method private disableNotificationEffects(Lcom/android/server/notification/NotificationRecord;I)Ljava/lang/String;
    .registers 5
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "listenerHints"    # I

    .line 937
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mDisableNotificationEffects:Z

    if-eqz v0, :cond_7

    .line 938
    const-string v0, "booleanState"

    return-object v0

    .line 941
    :cond_7
    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_f

    .line 942
    const-string/jumbo v0, "listenerHints"

    return-object v0

    .line 944
    :cond_f
    if-eqz p1, :cond_3c

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 945
    and-int/lit8 v0, p2, 0x2

    const/4 v1, 0x6

    if-eqz v0, :cond_2a

    .line 946
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v0

    if-eq v0, v1, :cond_2a

    .line 948
    const-string/jumbo v0, "listenerNoti"

    return-object v0

    .line 951
    :cond_2a
    and-int/lit8 v0, p2, 0x4

    if-eqz v0, :cond_3c

    .line 952
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v0

    if-ne v0, v1, :cond_3c

    .line 954
    const-string/jumbo v0, "listenerCall"

    return-object v0

    .line 958
    :cond_3c
    iget v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallState:I

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mZenModeHelper:Lcom/android/server/notification/ZenModeHelper;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/ZenModeHelper;->isCall(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 959
    const-string v0, "callState"

    return-object v0

    .line 962
    :cond_4b
    const/4 v0, 0x0

    return-object v0
.end method

.method private getManagedProfileId(I)I
    .registers 6
    .param p1, "parentUserId"    # I

    .line 1015
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mUm:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object v0

    .line 1016
    .local v0, "profiles":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/UserInfo;

    .line 1017
    .local v2, "profile":Landroid/content/pm/UserInfo;
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 1018
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    if-eq v3, p1, :cond_2f

    .line 1019
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    return v1

    .line 1021
    .end local v2    # "profile":Landroid/content/pm/UserInfo;
    :cond_2f
    goto :goto_a

    .line 1022
    :cond_30
    const/16 v1, -0x2710

    return v1
.end method

.method private getPoliteBit(Lcom/android/server/notification/NotificationRecord;)I
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 547
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v0

    packed-switch v0, :pswitch_data_10

    .line 553
    const/4 v0, 0x0

    return v0

    .line 551
    :pswitch_9
    const/16 v0, 0x10

    return v0

    .line 549
    :pswitch_c
    const/16 v0, 0x8

    return v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method

.method private getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 558
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 559
    const/4 v0, 0x0

    return v0

    .line 561
    :cond_8
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v0

    return v0
.end method

.method private getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 708
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 709
    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 712
    :cond_9
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F

    move-result v0

    return v0
.end method

.method private getVibrationIntensity(Lcom/android/server/notification/NotificationRecord;)F
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 716
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 717
    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 720
    :cond_9
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-static {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->-$$Nest$mgetVibrationIntensity(Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;Lcom/android/server/notification/NotificationRecord;)F

    move-result v0

    return v0
.end method

.method private isInCall()Z
    .registers 4

    .line 976
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallStateOffHook:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    .line 977
    return v1

    .line 979
    :cond_6
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    .line 980
    .local v0, "audioMode":I
    const/4 v2, 0x2

    if-eq v0, v2, :cond_12

    const/4 v2, 0x3

    if-ne v0, v2, :cond_13

    :cond_12
    goto :goto_15

    .line 984
    :cond_13
    const/4 v1, 0x0

    return v1

    .line 982
    :goto_15
    return v1
.end method

.method private isLoopingRingtoneNotification(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 4
    .param p1, "playingRecord"    # Lcom/android/server/notification/NotificationRecord;

    .line 633
    if-eqz p1, :cond_19

    .line 634
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_19

    .line 635
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    iget v0, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_19

    .line 636
    const/4 v0, 0x1

    return v0

    .line 639
    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method private isNotificationForCurrentUser(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z
    .registers 8
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "signals"    # Lcom/android/server/notification/NotificationAttentionHelper$Signals;

    .line 999
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1001
    .local v0, "token":J
    :try_start_4
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_24

    .line 1003
    .local v2, "currentUser":I
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1004
    nop

    .line 1005
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getUserId()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1f

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getUserId()I

    move-result v3

    if-eq v3, v2, :cond_1f

    invoke-static {p2}, Lcom/android/server/notification/NotificationAttentionHelper$Signals;->-$$Nest$fgetisCurrentProfile(Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z

    move-result v3

    if-eqz v3, :cond_20

    :cond_1f
    goto :goto_22

    :cond_20
    const/4 v3, 0x0

    goto :goto_23

    :goto_22
    const/4 v3, 0x1

    :goto_23
    return v3

    .line 1003
    .end local v2    # "currentUser":I
    :catchall_24
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1004
    throw v2
.end method

.method private isNotificationForWorkProfile(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 4
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1010
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    iget v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCurrentWorkProfileId:I

    if-ne v0, v1, :cond_14

    iget v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCurrentWorkProfileId:I

    const/16 v1, -0x2710

    if-eq v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 684
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotifications()Z

    .line 685
    const/4 v0, 0x0

    return v0
.end method

.method private synthetic lambda$createPolitenessStrategy$0(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 5
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 229
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 231
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 229
    const-string v2, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private synthetic lambda$createPolitenessStrategy$1(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 5
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 247
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 249
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 247
    const-string v2, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private synthetic lambda$playVibration$2(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;)V
    .registers 8
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "scaledEffect"    # Landroid/os/VibrationEffect;

    .line 735
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 737
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 735
    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/media/AudioManager;->getFocusRampTimeMs(ILandroid/media/AudioAttributes;)I

    move-result v0

    .line 738
    .local v0, "waitMs":I
    sget-boolean v1, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    const-string v2, "NotifAttentionHelper"

    if-eqz v1, :cond_37

    .line 739
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Delaying vibration for notification "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " by "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ms"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 739
    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    :cond_37
    int-to-long v3, v0

    :try_start_38
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3b
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3b} :catch_3c

    .line 744
    :goto_3b
    goto :goto_3e

    :catch_3c
    move-exception v1

    goto :goto_3b

    .line 747
    :goto_3e
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/android/server/notification/NotificationManagerPrivate;->getNotificationByKey(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v1

    if-eqz v1, :cond_7d

    .line 748
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 749
    const/4 v1, 0x1

    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/notification/NotificationAttentionHelper;->vibrate(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;Z)V

    goto :goto_95

    .line 751
    :cond_5b
    sget-boolean v1, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v1, :cond_95

    .line 752
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No vibration for notification "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 753
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": a new notification is vibrating, or effects were cleared while waiting"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 752
    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_95

    .line 758
    :cond_7d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No vibration for canceled notification "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 759
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 758
    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    :cond_95
    :goto_95
    return-void
.end method

.method private loadUserSettings()V
    .registers 5

    .line 316
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, -0x2

    const-string/jumbo v2, "notification_light_pulse"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_12

    const/4 v3, 0x1

    :cond_12
    move v0, v3

    .line 318
    .local v0, "pulseEnabled":Z
    iget-boolean v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    if-eq v1, v0, :cond_1c

    .line 319
    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    .line 320
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->updateLightsLocked()V

    .line 323
    :cond_1c
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotifications()Z

    .line 356
    return-void
.end method

.method private playSound(Lcom/android/server/notification/NotificationRecord;Landroid/net/Uri;)Z
    .registers 16
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "soundUri"    # Landroid/net/Uri;

    .line 644
    invoke-static {}, Landroid/media/audio/Flags;->focusExclusiveWithRecording()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    .line 646
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->shouldNotificationSoundPlay(Landroid/media/AudioAttributes;)Z

    move-result v0

    .local v0, "shouldPlay":Z
    goto :goto_30

    .line 652
    .end local v0    # "shouldPlay":Z
    :cond_13
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isAudioFocusExclusive()Z

    move-result v0

    nop

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 654
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v3

    invoke-static {v3}, Landroid/media/AudioAttributes;->toLegacyStreamType(Landroid/media/AudioAttributes;)I

    move-result v3

    .line 653
    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    if-eqz v0, :cond_2e

    move v0, v1

    goto :goto_2f

    :cond_2e
    move v0, v2

    :goto_2f
    nop

    .line 656
    .restart local v0    # "shouldPlay":Z
    :goto_30
    const-string v3, "NotifAttentionHelper"

    if-nez v0, :cond_52

    .line 657
    sget-boolean v1, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v1, :cond_51

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not playing sound "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " due to focus/volume"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    :cond_51
    return v2

    .line 661
    :cond_52
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v4

    iget v4, v4, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_5e

    move v8, v1

    goto :goto_5f

    :cond_5e
    move v8, v2

    .line 662
    .local v8, "looping":Z
    :goto_5f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v11

    .line 664
    .local v11, "identity":J
    :try_start_63
    iget-object v4, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v4}, Landroid/media/AudioManager;->getRingtonePlayer()Landroid/media/IRingtonePlayer;

    move-result-object v4

    .line 665
    .local v4, "player":Landroid/media/IRingtonePlayer;
    if-eqz v4, :cond_ae

    .line 666
    sget-boolean v5, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v5, :cond_94

    .line 667
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Playing sound "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " with attributes "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 667
    invoke-static {v3, v5}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_94

    .line 677
    .end local v4    # "player":Landroid/media/IRingtonePlayer;
    :catchall_90
    move-exception v1

    goto :goto_cc

    .line 674
    :catch_92
    move-exception v1

    goto :goto_b4

    .line 670
    .restart local v4    # "player":Landroid/media/IRingtonePlayer;
    :cond_94
    :goto_94
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v5

    invoke-virtual {v5}, Landroid/service/notification/StatusBarNotification;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    .line 671
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v9

    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->getSoundVolume(Lcom/android/server/notification/NotificationRecord;)F

    move-result v10

    .line 670
    move-object v5, v4

    move-object v6, p2

    invoke-interface/range {v5 .. v10}, Landroid/media/IRingtonePlayer;->playAsync(Landroid/net/Uri;Landroid/os/UserHandle;ZLandroid/media/AudioAttributes;F)V
    :try_end_a9
    .catch Landroid/os/RemoteException; {:try_start_63 .. :try_end_a9} :catch_92
    .catchall {:try_start_63 .. :try_end_a9} :catchall_90

    .line 672
    nop

    .line 677
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 672
    return v1

    .line 665
    :cond_ae
    nop

    .line 677
    .end local v4    # "player":Landroid/media/IRingtonePlayer;
    nop

    :goto_b0
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 678
    goto :goto_cb

    .line 674
    :goto_b4
    nop

    .line 675
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_b5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed playSound: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c9
    .catchall {:try_start_b5 .. :try_end_c9} :catchall_90

    .line 677
    nop

    .end local v1    # "e":Landroid/os/RemoteException;
    goto :goto_b0

    .line 679
    :goto_cb
    return v2

    .line 677
    :goto_cc
    invoke-static {v11, v12}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 678
    throw v1
.end method

.method private playVibration(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;Z)Z
    .registers 10
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "effect"    # Landroid/os/VibrationEffect;
    .param p3, "delayVibForSound"    # Z

    .line 727
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 729
    .local v0, "identity":J
    :try_start_4
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->getVibrationIntensity(Lcom/android/server/notification/NotificationRecord;)F

    move-result v2

    .line 730
    .local v2, "scale":F
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-eqz v3, :cond_19

    .line 731
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    invoke-virtual {v3, p2, v2}, Lcom/android/server/notification/VibratorHelper;->scale(Landroid/os/VibrationEffect;F)Landroid/os/VibrationEffect;

    move-result-object v3

    goto :goto_1a

    .line 767
    .end local v2    # "scale":F
    :catchall_17
    move-exception v2

    goto :goto_34

    .line 731
    .restart local v2    # "scale":F
    :cond_19
    move-object v3, p2

    .line 732
    .local v3, "scaledEffect":Landroid/os/VibrationEffect;
    :goto_1a
    if-eqz p3, :cond_2a

    .line 733
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/android/server/notification/NotificationAttentionHelper$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0, p1, v3}, Lcom/android/server/notification/NotificationAttentionHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;)V

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 761
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    goto :goto_2e

    .line 763
    :cond_2a
    const/4 v4, 0x0

    invoke-direct {p0, p1, v3, v4}, Lcom/android/server/notification/NotificationAttentionHelper;->vibrate(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;Z)V
    :try_end_2e
    .catchall {:try_start_4 .. :try_end_2e} :catchall_17

    .line 765
    :goto_2e
    nop

    .line 767
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 765
    const/4 v4, 0x1

    return v4

    .line 767
    .end local v2    # "scale":F
    .end local v3    # "scaledEffect":Landroid/os/VibrationEffect;
    :goto_34
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 768
    throw v2
.end method

.method private registerBroadcastListeners()V
    .registers 8

    .line 272
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v1, "android.hardware.telephony"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 273
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    new-instance v1, Lcom/android/server/notification/NotificationAttentionHelper$1;

    invoke-direct {v1, p0}, Lcom/android/server/notification/NotificationAttentionHelper$1;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;)V

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 283
    :cond_16
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 284
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 285
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 286
    const-string v1, "android.intent.action.PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 287
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 288
    const-string v1, "android.intent.action.USER_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 289
    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 290
    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 291
    const-string v1, "android.intent.action.USER_UNLOCKED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 292
    invoke-static {}, Lcom/android/server/notification/Flags;->crossAppPoliteNotifications()Z

    .line 297
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 299
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {}, Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;->-$$Nest$sfgetNOTIFICATION_LIGHT_PULSE_URI()Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSettingsObserver:Lcom/android/server/notification/NotificationAttentionHelper$SettingsObserver;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 302
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotifications()Z

    .line 313
    return-void
.end method

.method private vibrate(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;Z)V
    .registers 7
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "effect"    # Landroid/os/VibrationEffect;
    .param p3, "delayed"    # Z

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Notification ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getOpPkg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_2f

    const-string v1, "(Delayed)"

    goto :goto_31

    :cond_2f
    const-string v1, ""

    :goto_31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 777
    .local v0, "reason":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v1, p2, v2, v0}, Lcom/android/server/notification/VibratorHelper;->vibrate(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;Ljava/lang/String;)V

    .line 778
    return-void
.end method


# virtual methods
.method buzzBeepBlinkLocked(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)I
    .registers 28
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "signals"    # Lcom/android/server/notification/NotificationAttentionHelper$Signals;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mIsAutomotive:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_e

    iget-boolean v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationEffectsEnabledForAutomotive:Z

    if-nez v2, :cond_e

    .line 366
    return v3

    .line 368
    :cond_e
    const/4 v2, 0x0

    .line 369
    .local v2, "buzz":Z
    const/4 v4, 0x0

    .line 370
    .local v4, "beep":Z
    const/4 v5, 0x0

    .line 372
    .local v5, "blink":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v6

    .line 374
    .local v6, "key":Ljava/lang/String;
    sget-boolean v7, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    const-string v8, "NotifAttentionHelper"

    if-eqz v7, :cond_2f

    .line 375
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "buzzBeepBlinkLocked "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    :cond_2f
    invoke-direct/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v7

    if-eqz v7, :cond_3a

    .line 379
    iget-object v7, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v7, v1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->onNotificationPosted(Lcom/android/server/notification/NotificationRecord;)V

    .line 384
    :cond_3a
    iget-boolean v7, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mIsAutomotive:Z

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-eqz v7, :cond_4a

    .line 385
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getImportance()I

    move-result v7

    if-le v7, v9, :cond_48

    move v7, v10

    goto :goto_53

    :cond_48
    move v7, v3

    goto :goto_53

    .line 386
    :cond_4a
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getImportance()I

    move-result v7

    if-lt v7, v9, :cond_52

    move v7, v10

    goto :goto_53

    :cond_52
    move v7, v3

    :goto_53
    nop

    .line 388
    .local v7, "aboveThreshold":Z
    if-eqz v6, :cond_60

    iget-object v11, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    invoke-virtual {v6, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_60

    move v11, v10

    goto :goto_61

    :cond_60
    move v11, v3

    .line 389
    .local v11, "wasBeep":Z
    :goto_61
    if-eqz v6, :cond_6d

    iget-object v12, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6d

    move v12, v10

    goto :goto_6e

    :cond_6d
    move v12, v3

    .line 391
    .local v12, "wasBuzz":Z
    :goto_6e
    const/4 v13, 0x0

    .line 392
    .local v13, "hasValidVibrate":Z
    const/4 v14, 0x0

    .line 393
    .local v14, "hasValidSound":Z
    const/4 v15, 0x0

    .line 396
    .local v15, "sentAccessibilityEvent":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->isIntercepted()Z

    move-result v16

    if-eqz v16, :cond_82

    .line 397
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getSuppressedVisualEffects()I

    move-result v16

    and-int/lit8 v16, v16, 0x20

    if-eqz v16, :cond_82

    move/from16 v16, v10

    goto :goto_84

    :cond_82
    move/from16 v16, v3

    :goto_84
    nop

    .line 398
    .local v16, "suppressedByDnd":Z
    iget-boolean v3, v1, Lcom/android/server/notification/NotificationRecord;->isUpdate:Z

    if-nez v3, :cond_9b

    .line 399
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getImportance()I

    move-result v3

    if-le v3, v10, :cond_9b

    if-nez v16, :cond_9b

    .line 401
    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/NotificationAttentionHelper;->isNotificationForCurrentUser(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z

    move-result v3

    if-eqz v3, :cond_9b

    .line 402
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->sendAccessibilityEvent(Lcom/android/server/notification/NotificationRecord;)V

    .line 403
    const/4 v15, 0x1

    .line 406
    :cond_9b
    if-eqz v7, :cond_1c6

    invoke-direct/range {p0 .. p2}, Lcom/android/server/notification/NotificationAttentionHelper;->isNotificationForCurrentUser(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z

    move-result v17

    if-eqz v17, :cond_1c6

    .line 407
    iget-boolean v9, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mSystemReady:Z

    if-eqz v9, :cond_1be

    iget-object v9, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v9, :cond_1be

    .line 408
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getSound()Landroid/net/Uri;

    move-result-object v9

    .line 409
    .local v9, "soundUri":Landroid/net/Uri;
    if-eqz v9, :cond_bb

    sget-object v3, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    invoke-virtual {v3, v9}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bb

    move v3, v10

    goto :goto_bc

    :cond_bb
    const/4 v3, 0x0

    :goto_bc
    move v14, v3

    .line 410
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getVibration()Landroid/os/VibrationEffect;

    move-result-object v3

    .line 412
    .local v3, "vibration":Landroid/os/VibrationEffect;
    if-nez v3, :cond_f3

    if-eqz v14, :cond_f3

    iget-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 414
    invoke-virtual {v10}, Landroid/media/AudioManager;->getRingerModeInternal()I

    move-result v10

    move/from16 v18, v2

    const/4 v2, 0x1

    .end local v2    # "buzz":Z
    .local v18, "buzz":Z
    nop

    if-ne v10, v2, :cond_f5

    iget-object v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 417
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v10

    invoke-static {v10}, Landroid/media/AudioAttributes;->toLegacyStreamType(Landroid/media/AudioAttributes;)I

    move-result v10

    .line 416
    invoke-virtual {v2, v10}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    if-nez v2, :cond_f5

    .line 418
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getFlags()I

    move-result v2

    const/4 v10, 0x4

    and-int/2addr v2, v10

    if-eqz v2, :cond_eb

    const/4 v2, 0x1

    goto :goto_ec

    :cond_eb
    const/4 v2, 0x0

    .line 419
    .local v2, "insistent":Z
    :goto_ec
    iget-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    invoke-virtual {v10, v2}, Lcom/android/server/notification/VibratorHelper;->createFallbackVibration(Z)Landroid/os/VibrationEffect;

    move-result-object v3

    goto :goto_f5

    .line 412
    .end local v18    # "buzz":Z
    .local v2, "buzz":Z
    :cond_f3
    move/from16 v18, v2

    .line 421
    .end local v2    # "buzz":Z
    .restart local v18    # "buzz":Z
    :cond_f5
    :goto_f5
    if-eqz v3, :cond_f9

    const/4 v2, 0x1

    goto :goto_fa

    :cond_f9
    const/4 v2, 0x0

    :goto_fa
    move v13, v2

    .line 423
    if-eqz v13, :cond_107

    iget-boolean v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationCooldownVibrateUnlocked:Z

    if-eqz v2, :cond_107

    iget-boolean v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUserPresent:Z

    if-eqz v2, :cond_107

    const/4 v2, 0x1

    goto :goto_108

    :cond_107
    const/4 v2, 0x0

    .line 425
    .local v2, "vibrateOnly":Z
    :goto_108
    if-nez v14, :cond_10c

    if-eqz v13, :cond_10d

    :cond_10c
    goto :goto_10f

    :cond_10d
    const/4 v10, 0x0

    goto :goto_110

    :goto_10f
    const/4 v10, 0x1

    .line 426
    .local v10, "hasAudibleAlert":Z
    :goto_110
    if-eqz v10, :cond_1a3

    invoke-virtual/range {p0 .. p2}, Lcom/android/server/notification/NotificationAttentionHelper;->shouldMuteNotificationLocked(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z

    move-result v19

    if-nez v19, :cond_1a3

    .line 427
    if-nez v15, :cond_11e

    .line 428
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->sendAccessibilityEvent(Lcom/android/server/notification/NotificationRecord;)V

    .line 429
    const/4 v15, 0x1

    .line 431
    :cond_11e
    sget-boolean v19, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG:Z

    if-eqz v19, :cond_12a

    move/from16 v19, v4

    .end local v4    # "beep":Z
    .local v19, "beep":Z
    const-string v4, "Interrupting!"

    invoke-static {v8, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12c

    .end local v19    # "beep":Z
    .restart local v4    # "beep":Z
    :cond_12a
    move/from16 v19, v4

    .line 432
    .end local v4    # "beep":Z
    .restart local v19    # "beep":Z
    :goto_12c
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isInsistentUpdate(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v4

    .line 433
    .local v4, "isInsistentUpdate":Z
    if-eqz v14, :cond_14d

    if-nez v2, :cond_14d

    .line 434
    if-eqz v4, :cond_139

    .line 436
    const/16 v19, 0x1

    goto :goto_14d

    .line 438
    :cond_139
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isInCall()Z

    move-result v20

    if-eqz v20, :cond_145

    .line 439
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->playInCallNotification()V

    .line 440
    const/16 v19, 0x1

    goto :goto_149

    .line 442
    :cond_145
    invoke-direct {v0, v1, v9}, Lcom/android/server/notification/NotificationAttentionHelper;->playSound(Lcom/android/server/notification/NotificationRecord;Landroid/net/Uri;)Z

    move-result v19

    .line 444
    :goto_149
    if-eqz v19, :cond_14d

    .line 445
    iput-object v6, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    .line 450
    :cond_14d
    :goto_14d
    move/from16 v20, v5

    .end local v5    # "blink":Z
    .local v20, "blink":Z
    iget-object v5, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 451
    invoke-virtual {v5}, Landroid/media/AudioManager;->getRingerModeInternal()I

    move-result v5

    if-nez v5, :cond_159

    const/4 v5, 0x1

    goto :goto_15a

    :cond_159
    const/4 v5, 0x0

    .line 453
    .local v5, "ringerModeSilent":Z
    :goto_15a
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isInCall()Z

    move-result v21

    if-nez v21, :cond_181

    if-eqz v13, :cond_181

    if-nez v5, :cond_181

    .line 454
    if-eqz v4, :cond_16d

    .line 455
    const/16 v18, 0x1

    move/from16 v21, v2

    move/from16 v2, v18

    goto :goto_185

    .line 457
    :cond_16d
    if-eqz v14, :cond_175

    if-nez v2, :cond_175

    move/from16 v21, v2

    const/4 v2, 0x1

    goto :goto_178

    :cond_175
    move/from16 v21, v2

    const/4 v2, 0x0

    .end local v2    # "vibrateOnly":Z
    .local v21, "vibrateOnly":Z
    :goto_178
    invoke-direct {v0, v1, v3, v2}, Lcom/android/server/notification/NotificationAttentionHelper;->playVibration(Lcom/android/server/notification/NotificationRecord;Landroid/os/VibrationEffect;Z)Z

    move-result v2

    .line 458
    .end local v18    # "buzz":Z
    .local v2, "buzz":Z
    if-eqz v2, :cond_185

    .line 459
    iput-object v6, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    goto :goto_185

    .line 453
    .end local v21    # "vibrateOnly":Z
    .local v2, "vibrateOnly":Z
    .restart local v18    # "buzz":Z
    :cond_181
    move/from16 v21, v2

    .line 466
    .end local v2    # "vibrateOnly":Z
    .restart local v21    # "vibrateOnly":Z
    move/from16 v2, v18

    .end local v18    # "buzz":Z
    .local v2, "buzz":Z
    :cond_185
    :goto_185
    move/from16 v18, v2

    .end local v2    # "buzz":Z
    .restart local v18    # "buzz":Z
    iget-object v2, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    move-object/from16 v22, v3

    .end local v3    # "vibration":Landroid/os/VibrationEffect;
    .local v22, "vibration":Landroid/os/VibrationEffect;
    iget-object v3, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    .line 468
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v23

    move/from16 v24, v4

    .end local v4    # "isInsistentUpdate":Z
    .local v24, "isInsistentUpdate":Z
    invoke-virtual/range {v23 .. v23}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 466
    move/from16 v23, v5

    const/4 v5, 0x3

    .end local v5    # "ringerModeSilent":Z
    .local v23, "ringerModeSilent":Z
    invoke-virtual {v2, v3, v5, v4}, Landroid/view/accessibility/AccessibilityManager;->startFlashNotificationEvent(Landroid/content/Context;ILjava/lang/String;)Z

    .line 470
    .end local v23    # "ringerModeSilent":Z
    .end local v24    # "isInsistentUpdate":Z
    move/from16 v2, v18

    move/from16 v4, v19

    const/4 v3, 0x4

    goto :goto_1d1

    .line 426
    .end local v19    # "beep":Z
    .end local v20    # "blink":Z
    .end local v21    # "vibrateOnly":Z
    .end local v22    # "vibration":Landroid/os/VibrationEffect;
    .local v2, "vibrateOnly":Z
    .restart local v3    # "vibration":Landroid/os/VibrationEffect;
    .local v4, "beep":Z
    .local v5, "blink":Z
    :cond_1a3
    move/from16 v21, v2

    move-object/from16 v22, v3

    move/from16 v19, v4

    move/from16 v20, v5

    .line 470
    .end local v2    # "vibrateOnly":Z
    .end local v3    # "vibration":Landroid/os/VibrationEffect;
    .end local v4    # "beep":Z
    .end local v5    # "blink":Z
    .restart local v19    # "beep":Z
    .restart local v20    # "blink":Z
    .restart local v21    # "vibrateOnly":Z
    .restart local v22    # "vibration":Landroid/os/VibrationEffect;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getFlags()I

    move-result v2

    const/4 v3, 0x4

    and-int/2addr v2, v3

    if-eqz v2, :cond_1b9

    .line 471
    const/4 v14, 0x0

    move/from16 v2, v18

    move/from16 v4, v19

    goto :goto_1d1

    .line 470
    :cond_1b9
    move/from16 v2, v18

    move/from16 v4, v19

    goto :goto_1d1

    .line 407
    .end local v9    # "soundUri":Landroid/net/Uri;
    .end local v10    # "hasAudibleAlert":Z
    .end local v18    # "buzz":Z
    .end local v19    # "beep":Z
    .end local v20    # "blink":Z
    .end local v21    # "vibrateOnly":Z
    .end local v22    # "vibration":Landroid/os/VibrationEffect;
    .local v2, "buzz":Z
    .restart local v4    # "beep":Z
    .restart local v5    # "blink":Z
    :cond_1be
    move/from16 v18, v2

    move/from16 v19, v4

    move/from16 v20, v5

    const/4 v3, 0x4

    .end local v2    # "buzz":Z
    .end local v4    # "beep":Z
    .end local v5    # "blink":Z
    .restart local v18    # "buzz":Z
    .restart local v19    # "beep":Z
    .restart local v20    # "blink":Z
    goto :goto_1cd

    .line 406
    .end local v18    # "buzz":Z
    .end local v19    # "beep":Z
    .end local v20    # "blink":Z
    .restart local v2    # "buzz":Z
    .restart local v4    # "beep":Z
    .restart local v5    # "blink":Z
    :cond_1c6
    move/from16 v18, v2

    move/from16 v19, v4

    move/from16 v20, v5

    const/4 v3, 0x4

    .line 477
    .end local v2    # "buzz":Z
    .end local v4    # "beep":Z
    .end local v5    # "blink":Z
    .restart local v18    # "buzz":Z
    .restart local v19    # "beep":Z
    .restart local v20    # "blink":Z
    :goto_1cd
    move/from16 v2, v18

    move/from16 v4, v19

    .end local v18    # "buzz":Z
    .end local v19    # "beep":Z
    .restart local v2    # "buzz":Z
    .restart local v4    # "beep":Z
    :goto_1d1
    if-eqz v11, :cond_1d8

    if-nez v14, :cond_1d8

    .line 478
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearSoundLocked()V

    .line 480
    :cond_1d8
    if-eqz v12, :cond_1df

    if-nez v13, :cond_1df

    .line 481
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearVibrateLocked()V

    .line 486
    :cond_1df
    iget-object v5, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v5

    .line 487
    .local v5, "wasShowLights":Z
    move-object/from16 v9, p2

    invoke-virtual {v0, v1, v9, v7}, Lcom/android/server/notification/NotificationAttentionHelper;->canShowLightsLocked(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;Z)Z

    move-result v10

    if-eqz v10, :cond_204

    .line 488
    iget-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 489
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->updateLightsLocked()V

    .line 490
    iget-boolean v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mUseAttentionLight:Z

    if-eqz v10, :cond_202

    iget-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAttentionLight:Lcom/android/server/lights/LogicalLight;

    if-eqz v10, :cond_202

    .line 491
    iget-object v10, v0, Lcom/android/server/notification/NotificationAttentionHelper;->mAttentionLight:Lcom/android/server/lights/LogicalLight;

    invoke-virtual {v10}, Lcom/android/server/lights/LogicalLight;->pulse()V

    .line 493
    :cond_202
    const/4 v10, 0x1

    .end local v20    # "blink":Z
    .local v10, "blink":Z
    goto :goto_20b

    .line 494
    .end local v10    # "blink":Z
    .restart local v20    # "blink":Z
    :cond_204
    if-eqz v5, :cond_209

    .line 495
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/notification/NotificationAttentionHelper;->updateLightsLocked()V

    .line 497
    :cond_209
    move/from16 v10, v20

    .end local v20    # "blink":Z
    .restart local v10    # "blink":Z
    :goto_20b
    if-nez v2, :cond_211

    if-nez v4, :cond_211

    if-eqz v10, :cond_2a1

    .line 499
    :cond_211
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/service/notification/StatusBarNotification;->isGroup()Z

    move-result v17

    const-string v3, "INTERRUPTIVENESS: "

    if-eqz v17, :cond_24b

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/app/Notification;->isGroupSummary()Z

    move-result v17

    if-eqz v17, :cond_24b

    .line 500
    sget-boolean v17, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG_INTERRUPTIVENESS:Z

    if-eqz v17, :cond_2a1

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not interruptive: summary"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 501
    invoke-static {v8, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a1

    .line 504
    :cond_24b
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->canBubble()Z

    move-result v0

    if-eqz v0, :cond_271

    .line 505
    sget-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG_INTERRUPTIVENESS:Z

    if-eqz v0, :cond_2a1

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 507
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not interruptive: bubble"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 506
    invoke-static {v8, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a1

    .line 510
    :cond_271
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/android/server/notification/NotificationRecord;->setInterruptive(Z)V

    .line 511
    sget-boolean v0, Lcom/android/server/notification/NotificationAttentionHelper;->DEBUG_INTERRUPTIVENESS:Z

    if-eqz v0, :cond_294

    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 513
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is interruptive: alerted"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 512
    invoke-static {v8, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    :cond_294
    invoke-static {}, Landroid/app/Flags;->sortSectionByTime()Z

    move-result v0

    if-eqz v0, :cond_2a1

    .line 516
    if-nez v2, :cond_29e

    if-eqz v4, :cond_2a1

    .line 517
    :cond_29e
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->resetRankingTime()V

    .line 523
    :cond_2a1
    :goto_2a1
    if-eqz v4, :cond_2a5

    const/4 v0, 0x2

    goto :goto_2a6

    :cond_2a5
    const/4 v0, 0x0

    :goto_2a6
    or-int/2addr v0, v2

    if-eqz v10, :cond_2ab

    const/4 v3, 0x4

    goto :goto_2ac

    :cond_2ab
    const/4 v3, 0x0

    :goto_2ac
    or-int/2addr v0, v3

    invoke-direct/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->getPoliteBit(Lcom/android/server/notification/NotificationRecord;)I

    move-result v3

    or-int/2addr v0, v3

    .line 524
    .local v0, "buzzBeepBlinkLoggingCode":I
    if-lez v0, :cond_2d3

    .line 525
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/notification/NotificationRecord;->getLogMaker()Landroid/metrics/LogMaker;

    move-result-object v3

    .line 526
    const/16 v8, 0xc7

    invoke-virtual {v3, v8}, Landroid/metrics/LogMaker;->setCategory(I)Landroid/metrics/LogMaker;

    move-result-object v3

    .line 527
    const/4 v8, 0x1

    invoke-virtual {v3, v8}, Landroid/metrics/LogMaker;->setType(I)Landroid/metrics/LogMaker;

    move-result-object v3

    .line 528
    invoke-virtual {v3, v0}, Landroid/metrics/LogMaker;->setSubtype(I)Landroid/metrics/LogMaker;

    move-result-object v3

    .line 525
    invoke-static {v3}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/metrics/LogMaker;)V

    .line 529
    nop

    .line 530
    invoke-direct/range {p0 .. p1}, Lcom/android/server/notification/NotificationAttentionHelper;->getPolitenessState(Lcom/android/server/notification/NotificationRecord;)I

    move-result v3

    .line 529
    invoke-static {v6, v2, v4, v10, v3}, Lcom/android/server/EventLogTags;->writeNotificationAlert(Ljava/lang/String;IIII)V

    goto :goto_2d4

    .line 524
    :cond_2d3
    const/4 v8, 0x1

    .line 532
    :goto_2d4
    invoke-static {}, Lcom/android/server/notification/Flags;->politeNotifications()Z

    .line 541
    if-nez v2, :cond_2db

    if-eqz v4, :cond_2dc

    :cond_2db
    goto :goto_2de

    :cond_2dc
    const/4 v3, 0x0

    goto :goto_2df

    :goto_2de
    move v3, v8

    :goto_2df
    invoke-virtual {v1, v3}, Lcom/android/server/notification/NotificationRecord;->setAudiblyAlerted(Z)V

    .line 543
    return v0
.end method

.method canShowLightsLocked(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;Z)Z
    .registers 7
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "signals"    # Lcom/android/server/notification/NotificationAttentionHelper$Signals;
    .param p3, "aboveThreshold"    # Z

    .line 892
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSystemReady:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 893
    return v1

    .line 896
    :cond_6
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mHasLight:Z

    if-nez v0, :cond_b

    .line 897
    return v1

    .line 900
    :cond_b
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    if-nez v0, :cond_10

    .line 901
    return v1

    .line 904
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getLight()Lcom/android/server/notification/NotificationRecord$Light;

    move-result-object v0

    if-nez v0, :cond_17

    .line 905
    return v1

    .line 908
    :cond_17
    if-nez p3, :cond_1a

    .line 909
    return v1

    .line 912
    :cond_1a
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSuppressedVisualEffects()I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_23

    .line 913
    return v1

    .line 916
    :cond_23
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 917
    .local v0, "notification":Landroid/app/Notification;
    iget-boolean v2, p1, Lcom/android/server/notification/NotificationRecord;->isUpdate:Z

    if-eqz v2, :cond_32

    iget v2, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_32

    .line 918
    return v1

    .line 921
    :cond_32
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v2

    invoke-virtual {v2}, Landroid/service/notification/StatusBarNotification;->isGroup()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification;->suppressAlertingDueToGrouping()Z

    move-result v2

    if-eqz v2, :cond_47

    .line 922
    return v1

    .line 925
    :cond_47
    invoke-direct {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isInCall()Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 926
    return v1

    .line 929
    :cond_4e
    invoke-direct {p0, p1, p2}, Lcom/android/server/notification/NotificationAttentionHelper;->isNotificationForCurrentUser(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z

    move-result v2

    if-nez v2, :cond_55

    .line 930
    return v1

    .line 933
    :cond_55
    const/4 v1, 0x1

    return v1
.end method

.method public clearAttentionEffects()V
    .registers 1

    .line 856
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearSoundLocked()V

    .line 857
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearVibrateLocked()V

    .line 858
    invoke-direct {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearLightsLocked()V

    .line 859
    return-void
.end method

.method public clearEffectsLocked(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 843
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 844
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearSoundLocked()V

    .line 846
    :cond_b
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 847
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearVibrateLocked()V

    .line 849
    :cond_16
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 850
    .local v0, "removed":Z
    if-eqz v0, :cond_21

    .line 851
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->updateLightsLocked()V

    .line 853
    :cond_21
    return-void
.end method

.method clearSoundLocked()V
    .registers 7

    .line 812
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    .line 813
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 815
    .local v0, "identity":J
    :try_start_7
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2}, Landroid/media/AudioManager;->getRingtonePlayer()Landroid/media/IRingtonePlayer;

    move-result-object v2

    .line 816
    .local v2, "player":Landroid/media/IRingtonePlayer;
    if-eqz v2, :cond_17

    .line 817
    invoke-interface {v2}, Landroid/media/IRingtonePlayer;->stopAsync()V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_12} :catch_15
    .catchall {:try_start_7 .. :try_end_12} :catchall_13

    goto :goto_17

    .line 822
    .end local v2    # "player":Landroid/media/IRingtonePlayer;
    :catchall_13
    move-exception v2

    goto :goto_36

    .line 819
    :catch_15
    move-exception v2

    goto :goto_1c

    .line 822
    :cond_17
    :goto_17
    nop

    :goto_18
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 823
    goto :goto_35

    .line 819
    :goto_1c
    nop

    .line 820
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_1d
    const-string v3, "NotifAttentionHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed clearSoundLocked: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_1d .. :try_end_33} :catchall_13

    .line 822
    nop

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_18

    .line 824
    :goto_35
    return-void

    .line 822
    :goto_36
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 823
    throw v2
.end method

.method clearVibrateLocked()V
    .registers 4

    .line 827
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    .line 828
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 830
    .local v0, "identity":J
    :try_start_7
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    invoke-virtual {v2}, Lcom/android/server/notification/VibratorHelper;->cancelVibration()V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_11

    .line 832
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 833
    nop

    .line 834
    return-void

    .line 832
    :catchall_11
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 833
    throw v2
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;Lcom/android/server/notification/NotificationManagerService$DumpFilter;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "filter"    # Lcom/android/server/notification/NotificationManagerService$DumpFilter;

    .line 1067
    const-string v0, "\n  Notification attention state:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1068
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1069
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mSoundNotificationKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1070
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1071
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mVibrateNotificationKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1072
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1073
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mDisableNotificationEffects="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mDisableNotificationEffects:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1074
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mCallState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mCallState:I

    invoke-static {v1}, Lcom/android/server/notification/NotificationAttentionHelper;->callStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1076
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1077
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mSystemReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSystemReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1078
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1079
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  mNotificationPulseEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1081
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1082
    .local v0, "N":I
    if-lez v0, :cond_d5

    .line 1083
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1084
    const-string v1, "  Lights List:"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1085
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b0
    if-ge v1, v0, :cond_cf

    .line 1086
    add-int/lit8 v2, v0, -0x1

    if-ne v1, v2, :cond_bc

    .line 1087
    const-string v2, "  > "

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_c1

    .line 1089
    :cond_bc
    const-string v2, "    "

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1091
    :goto_c1
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1085
    add-int/lit8 v1, v1, 0x1

    goto :goto_b0

    :cond_cf
    nop

    .line 1093
    .end local v1    # "i":I
    const-string v1, "  "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1096
    :cond_d5
    return-void
.end method

.method getPolitenessStrategy()Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 255
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    return-object v0
.end method

.method getVibratorHelper()Lcom/android/server/notification/VibratorHelper;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1740
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    return-object v0
.end method

.method isCurrentlyInsistent()Z
    .registers 3

    .line 571
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/android/server/notification/NotificationManagerPrivate;->getNotificationByKey(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/notification/NotificationAttentionHelper;->isLoopingRingtoneNotification(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    nop

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    .line 573
    invoke-interface {v0, v1}, Lcom/android/server/notification/NotificationManagerPrivate;->getNotificationByKey(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v0

    .line 572
    invoke-direct {p0, v0}, Lcom/android/server/notification/NotificationAttentionHelper;->isLoopingRingtoneNotification(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v0, 0x0

    goto :goto_21

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 571
    :goto_21
    return v0
.end method

.method isInsistentUpdate(Lcom/android/server/notification/NotificationRecord;)Z
    .registers 4
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 565
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSoundNotificationKey:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 566
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibrateNotificationKey:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 567
    :cond_18
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isCurrentlyInsistent()Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 565
    :goto_21
    return v0
.end method

.method public onSystemReady()V
    .registers 4

    .line 259
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSystemReady:Z

    .line 261
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v1, "android.hardware.type.automotive"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mIsAutomotive:Z

    .line 262
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110181

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationEffectsEnabledForAutomotive:Z

    .line 265
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 266
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mKeyguardManager:Landroid/app/KeyguardManager;

    .line 268
    invoke-direct {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->registerBroadcastListeners()V

    .line 269
    return-void
.end method

.method public onUserInteraction(Lcom/android/server/notification/NotificationRecord;)V
    .registers 3
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1061
    invoke-direct {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isPoliteNotificationFeatureEnabled(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1062
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mStrategy:Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;

    invoke-virtual {v0, p1}, Lcom/android/server/notification/NotificationAttentionHelper$PolitenessStrategy;->onUserInteraction(Lcom/android/server/notification/NotificationRecord;)V

    .line 1064
    :cond_b
    return-void
.end method

.method playInCallNotification()V
    .registers 5

    .line 782
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 783
    .local v0, "cr":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v1}, Landroid/media/AudioManager;->getRingerModeInternal()I

    move-result v1

    const/4 v2, 0x2

    nop

    if-ne v1, v2, :cond_26

    .line 785
    invoke-virtual {v0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v1

    .line 784
    const-string/jumbo v2, "in_call_notification_enabled"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    if-eqz v1, :cond_26

    .line 786
    new-instance v1, Lcom/android/server/notification/NotificationAttentionHelper$2;

    invoke-direct {v1, p0}, Lcom/android/server/notification/NotificationAttentionHelper$2;-><init>(Lcom/android/server/notification/NotificationAttentionHelper;)V

    .line 807
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 809
    :cond_26
    return-void
.end method

.method sendAccessibilityEvent(Lcom/android/server/notification/NotificationRecord;)V
    .registers 11
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;

    .line 1026
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_9

    .line 1027
    return-void

    .line 1030
    :cond_9
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 1031
    .local v0, "notification":Landroid/app/Notification;
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v1

    invoke-virtual {v1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1032
    .local v1, "packageName":Ljava/lang/CharSequence;
    nop

    .line 1033
    const/16 v2, 0x40

    invoke-static {v2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v2

    .line 1034
    .local v2, "event":Landroid/view/accessibility/AccessibilityEvent;
    invoke-virtual {v2, v1}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    .line 1035
    const-class v3, Landroid/app/Notification;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    .line 1036
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getPackageVisibilityOverride()I

    move-result v3

    .line 1037
    .local v3, "visibilityOverride":I
    const/16 v4, -0x3e8

    if-ne v3, v4, :cond_33

    .line 1038
    iget v4, v0, Landroid/app/Notification;->visibility:I

    goto :goto_34

    :cond_33
    move v4, v3

    .line 1039
    .local v4, "notifVisibility":I
    :goto_34
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    .line 1040
    .local v5, "userId":I
    const/4 v6, 0x1

    if-ltz v5, :cond_49

    iget-object v7, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {v7, v5}, Landroid/app/KeyguardManager;->isDeviceLocked(I)Z

    move-result v7

    if-eqz v7, :cond_49

    move v7, v6

    goto :goto_4a

    :cond_49
    const/4 v7, 0x0

    .line 1041
    .local v7, "needPublic":Z
    :goto_4a
    if-eqz v7, :cond_54

    if-eq v4, v6, :cond_54

    .line 1044
    iget-object v6, v0, Landroid/app/Notification;->publicVersion:Landroid/app/Notification;

    invoke-virtual {v2, v6}, Landroid/view/accessibility/AccessibilityEvent;->setParcelableData(Landroid/os/Parcelable;)V

    goto :goto_57

    .line 1046
    :cond_54
    invoke-virtual {v2, v0}, Landroid/view/accessibility/AccessibilityEvent;->setParcelableData(Landroid/os/Parcelable;)V

    .line 1048
    :goto_57
    iget-object v6, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 1049
    .local v6, "tickerText":Ljava/lang/CharSequence;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_66

    .line 1050
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1053
    :cond_66
    iget-object v8, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v8, v2}, Landroid/view/accessibility/AccessibilityManager;->sendAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1054
    return-void
.end method

.method setAccessibilityManager(Landroid/view/accessibility/AccessibilityManager;)V
    .registers 2
    .param p1, "am"    # Landroid/view/accessibility/AccessibilityManager;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1735
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    .line 1736
    return-void
.end method

.method setAudioManager(Landroid/media/AudioManager;)V
    .registers 2
    .param p1, "audioManager"    # Landroid/media/AudioManager;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1766
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAudioManager:Landroid/media/AudioManager;

    .line 1767
    return-void
.end method

.method setInCallStateOffHook(Z)V
    .registers 2
    .param p1, "inCallStateOffHook"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1771
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mInCallStateOffHook:Z

    .line 1772
    return-void
.end method

.method setIsAutomotive(Z)V
    .registers 2
    .param p1, "isAutomotive"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1715
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mIsAutomotive:Z

    .line 1716
    return-void
.end method

.method setKeyguardManager(Landroid/app/KeyguardManager;)V
    .registers 2
    .param p1, "keyguardManager"    # Landroid/app/KeyguardManager;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1730
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mKeyguardManager:Landroid/app/KeyguardManager;

    .line 1731
    return-void
.end method

.method setLights(Lcom/android/server/lights/LogicalLight;)V
    .registers 2
    .param p1, "light"    # Lcom/android/server/lights/LogicalLight;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1760
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    .line 1761
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mAttentionLight:Lcom/android/server/lights/LogicalLight;

    .line 1762
    return-void
.end method

.method setNotificationEffectsEnabledForAutomotive(Z)V
    .registers 2
    .param p1, "isEnabled"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1720
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationEffectsEnabledForAutomotive:Z

    .line 1721
    return-void
.end method

.method setScreenOn(Z)V
    .registers 2
    .param p1, "on"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1750
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mScreenOn:Z

    .line 1751
    return-void
.end method

.method setSystemReady(Z)V
    .registers 2
    .param p1, "systemReady"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1725
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mSystemReady:Z

    .line 1726
    return-void
.end method

.method setUserPresent(Z)V
    .registers 2
    .param p1, "userPresent"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1755
    iput-boolean p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mUserPresent:Z

    .line 1756
    return-void
.end method

.method setVibratorHelper(Lcom/android/server/notification/VibratorHelper;)V
    .registers 2
    .param p1, "helper"    # Lcom/android/server/notification/VibratorHelper;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1745
    iput-object p1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mVibratorHelper:Lcom/android/server/notification/VibratorHelper;

    .line 1746
    return-void
.end method

.method shouldMuteNotificationLocked(Lcom/android/server/notification/NotificationRecord;Lcom/android/server/notification/NotificationAttentionHelper$Signals;)Z
    .registers 10
    .param p1, "record"    # Lcom/android/server/notification/NotificationRecord;
    .param p2, "signals"    # Lcom/android/server/notification/NotificationAttentionHelper$Signals;

    .line 578
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 579
    .local v0, "notification":Landroid/app/Notification;
    iget-boolean v1, p1, Lcom/android/server/notification/NotificationRecord;->isUpdate:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    iget v1, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_10

    .line 580
    return v2

    .line 584
    :cond_10
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->shouldPostSilently()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 585
    return v2

    .line 589
    :cond_17
    invoke-static {p2}, Lcom/android/server/notification/NotificationAttentionHelper$Signals;->-$$Nest$fgetlistenerHints(Lcom/android/server/notification/NotificationAttentionHelper$Signals;)I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/android/server/notification/NotificationAttentionHelper;->disableNotificationEffects(Lcom/android/server/notification/NotificationRecord;I)Ljava/lang/String;

    move-result-object v1

    .line 590
    .local v1, "disableEffects":Ljava/lang/String;
    if-eqz v1, :cond_25

    .line 591
    invoke-static {p1, v1}, Lcom/android/server/notification/ZenLog;->traceDisableEffects(Lcom/android/server/notification/NotificationRecord;Ljava/lang/String;)V

    .line 592
    return v2

    .line 596
    :cond_25
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->isIntercepted()Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 597
    return v2

    .line 601
    :cond_2c
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v3

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->isGroup()Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 602
    invoke-virtual {v0}, Landroid/app/Notification;->suppressAlertingDueToGrouping()Z

    move-result v3

    if-eqz v3, :cond_3d

    .line 603
    return v2

    .line 608
    :cond_3d
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getSbn()Landroid/service/notification/StatusBarNotification;

    move-result-object v3

    invoke-virtual {v3}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 609
    .local v3, "pkg":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mUsageStats:Lcom/android/server/notification/NotificationUsageStats;

    invoke-virtual {v4, v3}, Lcom/android/server/notification/NotificationUsageStats;->isAlertRateLimited(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 610
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Muting recently noisy "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NotifAttentionHelper"

    invoke-static {v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    return v2

    .line 615
    :cond_68
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isCurrentlyInsistent()Z

    move-result v4

    if-eqz v4, :cond_75

    invoke-virtual {p0, p1}, Lcom/android/server/notification/NotificationAttentionHelper;->isInsistentUpdate(Lcom/android/server/notification/NotificationRecord;)Z

    move-result v4

    if-nez v4, :cond_75

    .line 616
    return v2

    .line 620
    :cond_75
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->canBubble()Z

    move-result v4

    const/4 v5, 0x0

    nop

    if-eqz v4, :cond_8f

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->isFlagBubbleRemoved()Z

    move-result v4

    if-nez v4, :cond_8d

    .line 621
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Notification;->isBubbleNotification()Z

    move-result v4

    if-eqz v4, :cond_8f

    :cond_8d
    move v4, v2

    goto :goto_90

    :cond_8f
    move v4, v5

    :goto_90
    nop

    .line 622
    .local v4, "isBubbleOrOverflowed":Z
    iget-boolean v6, p1, Lcom/android/server/notification/NotificationRecord;->isUpdate:Z

    if-eqz v6, :cond_b6

    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->isInterruptive()Z

    move-result v6

    if-nez v6, :cond_b6

    if-eqz v4, :cond_b6

    .line 623
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Notification;->getBubbleMetadata()Landroid/app/Notification$BubbleMetadata;

    move-result-object v6

    if-eqz v6, :cond_b6

    .line 624
    invoke-virtual {p1}, Lcom/android/server/notification/NotificationRecord;->getNotification()Landroid/app/Notification;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Notification;->getBubbleMetadata()Landroid/app/Notification$BubbleMetadata;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Notification$BubbleMetadata;->isNotificationSuppressed()Z

    move-result v6

    if-eqz v6, :cond_b6

    .line 625
    return v2

    .line 629
    :cond_b6
    return v5
.end method

.method public updateDisableNotificationEffectsLocked(I)V
    .registers 3
    .param p1, "status"    # I

    .line 966
    const/high16 v0, 0x40000

    and-int/2addr v0, p1

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mDisableNotificationEffects:Z

    .line 969
    iget-boolean v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mDisableNotificationEffects:Z

    if-eqz v0, :cond_11

    .line 971
    invoke-virtual {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->clearAttentionEffects()V

    .line 973
    :cond_11
    return-void
.end method

.method updateLightsLocked()V
    .registers 8

    .line 862
    iget-object v0, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    if-nez v0, :cond_5

    .line 863
    return-void

    .line 867
    :cond_5
    const/4 v0, 0x0

    .line 868
    .local v0, "ledNotification":Lcom/android/server/notification/NotificationRecord;
    :goto_6
    const/4 v1, 0x1

    if-nez v0, :cond_44

    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_44

    .line 869
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 870
    .local v1, "owner":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNMP:Lcom/android/server/notification/NotificationManagerPrivate;

    invoke-interface {v2, v1}, Lcom/android/server/notification/NotificationManagerPrivate;->getNotificationByKey(Ljava/lang/String;)Lcom/android/server/notification/NotificationRecord;

    move-result-object v0

    .line 871
    if-nez v0, :cond_43

    .line 872
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "LED Notification does not exist: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NotifAttentionHelper"

    invoke-static {v3, v2}, Landroid/util/Slog;->wtfStack(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    iget-object v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mLights:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 875
    .end local v1    # "owner":Ljava/lang/String;
    :cond_43
    goto :goto_6

    .line 878
    :cond_44
    if-eqz v0, :cond_50

    invoke-direct {p0}, Lcom/android/server/notification/NotificationAttentionHelper;->isInCall()Z

    move-result v2

    if-nez v2, :cond_50

    iget-boolean v2, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mScreenOn:Z

    if-eqz v2, :cond_51

    :cond_50
    goto :goto_67

    .line 881
    :cond_51
    invoke-virtual {v0}, Lcom/android/server/notification/NotificationRecord;->getLight()Lcom/android/server/notification/NotificationRecord$Light;

    move-result-object v2

    .line 882
    .local v2, "light":Lcom/android/server/notification/NotificationRecord$Light;
    if-eqz v2, :cond_6c

    iget-boolean v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationPulseEnabled:Z

    if-eqz v3, :cond_6c

    .line 884
    iget-object v3, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    iget v4, v2, Lcom/android/server/notification/NotificationRecord$Light;->color:I

    iget v5, v2, Lcom/android/server/notification/NotificationRecord$Light;->onMs:I

    iget v6, v2, Lcom/android/server/notification/NotificationRecord$Light;->offMs:I

    invoke-virtual {v3, v4, v1, v5, v6}, Lcom/android/server/lights/LogicalLight;->setFlashing(IIII)V

    goto :goto_6c

    .line 879
    .end local v2    # "light":Lcom/android/server/notification/NotificationRecord$Light;
    :goto_67
    iget-object v1, p0, Lcom/android/server/notification/NotificationAttentionHelper;->mNotificationLight:Lcom/android/server/lights/LogicalLight;

    invoke-virtual {v1}, Lcom/android/server/lights/LogicalLight;->turnOff()V

    .line 888
    :cond_6c
    :goto_6c
    return-void
.end method
