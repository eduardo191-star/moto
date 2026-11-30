.class public Lcom/moto/feature/GeneralFeature;
.super Ljava/lang/Object;
.source "GeneralFeature.java"


# static fields
.field static final blacklist DEBUG:Z

.field public static final blacklist ENABLE_APP_LIMIT_WHITE_LIST:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MOTO_FEATURE_GLANCE:Z

.field public static final blacklist MOTO_GENERAL_AUTO_SIM_LANGUAGE:Z

.field public static final blacklist MOTO_GENERAL_COMMON:Z

.field public static final blacklist MOTO_GENERAL_ENABLE_LIMIT_APP:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_6488_PAKS:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_BATTERY_SAVER:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_CHOPCHOP_FLASHLIGHT:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_CLIENT_ID:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_COLORS:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DEMO_MODE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DIGITALTURBINE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DOLBY_GAME_PROFILE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DOUBLE_TAP_LIGHT:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DOUBLE_TAP_SLEEP:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_DROPBOX:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_ENABLE_HELLO_SYSTEMUI_UI:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_FACEBOOK:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_FACEBOOK_DISABLEMENT:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_HARDWARE_DEVICE_INFO:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_HBM:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_HIDE_GESTURE_HANDLE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_IRONSOURCE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_LIFT_UNLOCK:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_LOW_STORAGE_WARNING:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_MATERIAL_YOU:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_MOTOCARE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_MOTOFEEDBACK:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_MOTOHELP:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_MOTO_SETUPWIZARD:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_NOTIFICATION_RAMP:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_OTA:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_POCKET_MODE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_QUICK_LAUNCH:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_SAR:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_SETUPWIZARD_SHUTDOWN:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_SHUTDOWN_ANIMATIONT:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_SIDE_BAR:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_SPLIT_INTERNET:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_TAP_TO_WAKE:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_THREE_FINGER_SCREENSHOT:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_TIMEWEATHER:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_USB_CONNECTION:Z

.field public static final blacklist MOTO_GENERAL_FEATURE_WALLPAPER_THEME:Z

.field public static final blacklist MOTO_GENERAL_MOTOSECURE:Z

.field public static final blacklist MOTO_GENERAL_SIMLOCK_ADB_SUPPORT:Z

.field public static final blacklist MOTO_GENERAL_SIMLOCK_SUPPORT:Z

.field public static final blacklist MOTO_GENERAL_SupportDualSIM:Z

.field public static final blacklist MOTO_GENERAL_WRITE_IMEISV_SUPPORT:Z

.field public static final blacklist MOTO_TABOOLA:Z

.field static final blacklist TAG:Ljava/lang/String; = "GeneralFeature"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 16
    const-string v0, "persist.generalfeature.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->DEBUG:Z

    .line 19
    const-string v0, "ro.moto.general.usb.connection"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_USB_CONNECTION:Z

    .line 22
    const-string v0, "ro.moto.general.common"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    .line 26
    const-string v0, "persist.jcf.ft.sar"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SAR:Z

    .line 30
    const-string v0, "ro.moto.general.feature.supportdualsim"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_SupportDualSIM:Z

    .line 33
    const-string v0, "ro.moto.general.feature.auto_sim_language"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_AUTO_SIM_LANGUAGE:Z

    .line 36
    const-string v0, "ro.moto.general.feature.simlock_support"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_SIMLOCK_SUPPORT:Z

    .line 39
    const-string v0, "ro.moto.general.feature.simlock_adb_support"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_SIMLOCK_ADB_SUPPORT:Z

    .line 42
    const-string v0, "ro.moto.general.feature.write_imeisv_support"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_WRITE_IMEISV_SUPPORT:Z

    .line 45
    const-string v0, "ro.moto.general.dropbox"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DROPBOX:Z

    .line 48
    const-string v0, "persist.jcf.wallpaper.theme"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_WALLPAPER_THEME:Z

    .line 52
    const-string v0, "persist.jcf.shutdown.animation"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SHUTDOWN_ANIMATIONT:Z

    .line 56
    const-string v0, "persist.jcf.chopchop_flashlight"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_CHOPCHOP_FLASHLIGHT:Z

    .line 60
    const-string v0, "persist.jcf.setupwizard.shutdown"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SETUPWIZARD_SHUTDOWN:Z

    .line 64
    const-string v0, "ro.moto.general.motocare"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_MOTOCARE:Z

    .line 68
    const-string v0, "ro.moto.general.time_weather"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_TIMEWEATHER:Z

    .line 72
    const-string v0, "ro.moto.general.ironsource"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_IRONSOURCE:Z

    .line 76
    const-string v0, "ro.moto.general.dinitalturbine"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DIGITALTURBINE:Z

    .line 80
    const-string v0, "ro.moto.general.motofeedback"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_MOTOFEEDBACK:Z

    .line 84
    const-string v0, "ro.moto.general.threefinger.screenshot"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_THREE_FINGER_SCREENSHOT:Z

    .line 85
    const-string v0, "ro.moto.general.sidebar"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SIDE_BAR:Z

    .line 86
    const-string v0, "ro.moto.general.doubletap.sleep"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DOUBLE_TAP_SLEEP:Z

    .line 87
    const-string v0, "ro.moto.general.doubletap.light"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DOUBLE_TAP_LIGHT:Z

    .line 88
    const-string v0, "ro.moto.general.batterysaver"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_BATTERY_SAVER:Z

    .line 89
    const-string v0, "ro.moto.general.hide.gesturehandle"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_HIDE_GESTURE_HANDLE:Z

    .line 90
    const-string v0, "ro.moto.general.feature.split.internet"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_SPLIT_INTERNET:Z

    .line 91
    const-string v0, "ro.moto.general.feature.enable_systemui_hello_ui"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_ENABLE_HELLO_SYSTEMUI_UI:Z

    .line 95
    const-string v0, "ro.moto.general.clientid"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_CLIENT_ID:Z

    .line 99
    const-string v0, "ro.moto.general.feature.ota"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_OTA:Z

    .line 100
    const-string v0, "persist.jcf.limit_app"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_ENABLE_LIMIT_APP:Z

    .line 101
    const-string v0, "com.motorola.ccc.ota"

    invoke-static {v0}, Lcom/moto/feature/GeneralFeature;->arryToArraylist(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcom/moto/feature/GeneralFeature;->ENABLE_APP_LIMIT_WHITE_LIST:Ljava/util/ArrayList;

    .line 113
    const-string v0, "ro.moto.general.colors"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_COLORS:Z

    .line 116
    const-string v0, "ro.moto.general.facebook.disablement"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_FACEBOOK_DISABLEMENT:Z

    .line 120
    const-string v0, "ro.moto.general.notification.ramp"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_NOTIFICATION_RAMP:Z

    .line 124
    const-string v0, "ro.moto.ft.demo_mode"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DEMO_MODE:Z

    .line 128
    const-string v0, "ro.moto.general.moto_setupwizard"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_MOTO_SETUPWIZARD:Z

    .line 132
    const-string v0, "ro.moto.general.low_storage_warning"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_LOW_STORAGE_WARNING:Z

    .line 135
    const-string v0, "ro.moto.hardware.information"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_HARDWARE_DEVICE_INFO:Z

    .line 139
    const-string v0, "ro.moto.general.motohelp"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_MOTOHELP:Z

    .line 143
    const-string v0, "ro.moto.general.hbm"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_HBM:Z

    .line 146
    const-string v0, "ro.moto.general.feature.facebook"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_FACEBOOK:Z

    .line 153
    const-string v0, "ro.moto.general.feature.6488"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_6488_PAKS:Z

    .line 157
    const-string v0, "ro.moto.feature.glance"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_FEATURE_GLANCE:Z

    .line 161
    const-string v0, "ro.moto.general.motosecure"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_MOTOSECURE:Z

    .line 165
    const-string v0, "ro.moto.taboola"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_TABOOLA:Z

    .line 169
    const-string v0, "ro.moto.general.feature.pocket_mode"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_POCKET_MODE:Z

    .line 174
    const-string v0, "ro.moto.general.feature.tap_to_wake"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_TAP_TO_WAKE:Z

    .line 179
    const-string v0, "ro.moto.general.feature.dolby_game_profile"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_DOLBY_GAME_PROFILE:Z

    .line 185
    const-string v0, "ro.moto.general.feature.material_you"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_MATERIAL_YOU:Z

    .line 188
    const-string v0, "ro.moto.general.feature.lift_unlock"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_LIFT_UNLOCK:Z

    .line 191
    const-string v0, "ro.moto.general.feature.quick_launch"

    invoke-static {v0, v1}, Lcom/moto/feature/GeneralFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_QUICK_LAUNCH:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist arryToArraylist(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5
    .param p0, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 105
    .local v1, "array":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    array-length v3, v1

    if-ge v2, v3, :cond_1f

    .line 106
    aget-object v3, v1, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1c

    aget-object v3, v1, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 108
    .end local v2    # "i":I
    :cond_1f
    return-object v0
.end method

.method public static blacklist getBoolean(Ljava/lang/String;Z)Z
    .registers 3
    .param p0, "featureKey"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 202
    invoke-static {p0, p1}, Lcom/journey/system/JourneyCustomFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist getValue(Ljava/lang/String;)Z
    .registers 2
    .param p0, "featureKey"    # Ljava/lang/String;

    .line 198
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/journey/system/JourneyCustomFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
