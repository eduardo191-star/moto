.class public final Lcom/motorola/android/provider/MotorolaSettings$System;
.super Lcom/motorola/android/provider/MotorolaSettings$NameValueTable;
.source "MotorolaSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/MotorolaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "System"
.end annotation


# static fields
.field public static final AUTO_LITE_REFRESH_RATE:Ljava/lang/String; = "auto_lite_refresh_rate"

.field public static final CLI_ACCELEROMETER_ROTATION:Ljava/lang/String; = "cli_accelerometer_rotation"

.field public static final CLI_FONT_SCALE:Ljava/lang/String; = "cli_font_scale"

.field public static final CLI_USER_ROTATION:Ljava/lang/String; = "cli_user_rotation"

.field public static final CONTENT_URI:Landroid/net/Uri;

.field public static final DEFAULT_PEAK_REFRESH_RATE:Ljava/lang/String; = "default_peak_refresh_rate"

.field public static final DESKTOP_DISPLAY_SIZE_SCALE:Ljava/lang/String; = "desktop_display_size_scale"

.field public static final DESKTOP_FONT_SIZE_SCALE:Ljava/lang/String; = "desktop_font_size_scale"

.field public static final DESKTOP_RESOLUTION_DP:Ljava/lang/String; = "desktop_resolution_dp"

.field public static final DESKTOP_RESOLUTION_REMOTE:Ljava/lang/String; = "desktop_resolution_remote"

.field public static final DESKTOP_RESOLUTION_WFD:Ljava/lang/String; = "desktop_resolution_wfd"

.field public static final FIXED_ON_PEAK_REFRESH_RATE:Ljava/lang/String; = "fixed_on_peak_refresh_rate"

.field public static final FLIP_OPEN_SOUND:Ljava/lang/String; = "flip_open_sound"

.field public static final FLIP_OPEN_SOUND_ENABLED:Ljava/lang/String; = "flip_open_sound_enabled"

.field public static final FORCE_ASPECT_RATIO:Ljava/lang/String; = "moto_force_aspect_ratio"

.field public static final GLOBAL_COLOR_RGB:Ljava/lang/String; = "global_color_rgb"

.field public static final GLOBAL_COLOR_TEMPERATURE:Ljava/lang/String; = "global_color_temperature"

.field public static final MIRROR_CAST_DISPLAY_SIZE_SCALE:Ljava/lang/String; = "mirror_cast_display_size_scale"

.field public static final MIRROR_CAST_FONT_SIZE_SCALE:Ljava/lang/String; = "mirror_cast_font_size_scale"

.field public static final MOTO_RAZRLABS_ENABLED:Ljava/lang/String; = "moto_razrlabs_enabled"

.field public static final MOTO_WLC_SLOW_CHARGING_NOTIFICATION:Ljava/lang/String; = "moto_wlc_slow_charging_notification"

.field private static final MOVED_TO_GLOBAL:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final OUTGOING_CALL_VIBRATION:Ljava/lang/String; = "outgoing_call_vibration"

.field public static final OVERHEAT_MODE_MAX_REFRESH_RATE:Ljava/lang/String; = "overheat_mode_max_refresh_rate"

.field public static final OVERHEAT_MODE_MIN_REFRESH_RATE:Ljava/lang/String; = "overheat_mode_min_refresh_rate"

.field public static final POWER_SAVE_SEC_MIRACAST:Ljava/lang/String; = "power_save_sec_miracast"

.field public static final POWER_SAVE_SEC_RDP:Ljava/lang/String; = "power_save_sec_rdp"

.field public static final REMOTE_DESKTOP_DISPLAY_SIZE_SCALE:Ljava/lang/String; = "remote_desktop_display_size_scale"

.field public static final REMOTE_DESKTOP_FONT_SIZE_SCALE:Ljava/lang/String; = "remote_desktop_font_size_scale"

.field public static final REVERSE_MOUSE_PRIMARY_BUTTON:Ljava/lang/String; = "reverse_mouse_primary_button"

.field public static final SCRAMBLE_PIN_LAYOUT:Ljava/lang/String; = "scramble_pin_layout"

.field public static final SHOW_HOVERS:Ljava/lang/String; = "show_hovers"

.field public static final SYSTEM_OPTIMIZED_REFRESH_RATE:Ljava/lang/String; = "system_optimized_refresh_rate"

.field public static final SYSTEM_PEAK_REFRESH_RATE:Ljava/lang/String; = "system_peak_refresh_rate"

.field public static final TWO_FACTOR_AUTHENTICATION:Ljava/lang/String; = "two_factor_authentication"

.field private static final sNameValueCache:Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;

.field private static final sProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 567
    nop

    .line 568
    const-string v0, "content://com.motorola.android.providers.settings/system"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->CONTENT_URI:Landroid/net/Uri;

    .line 570
    new-instance v0, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    sget-object v1, Lcom/motorola/android/provider/MotorolaSettings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1}, Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;-><init>(Landroid/net/Uri;)V

    sput-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->sProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    .line 573
    new-instance v0, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;

    sget-object v1, Lcom/motorola/android/provider/MotorolaSettings$System;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "PUT_system"

    sget-object v3, Lcom/motorola/android/provider/MotorolaSettings$System;->sProviderHolder:Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;

    const-string v4, "GET_system"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Lcom/motorola/android/provider/MotorolaSettings$ContentProviderHolder;)V

    sput-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->sNameValueCache:Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;

    .line 583
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->MOVED_TO_GLOBAL:Ljava/util/HashSet;

    .line 584
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->MOVED_TO_GLOBAL:Ljava/util/HashSet;

    const-string v1, "desktop_resolution_dp"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 585
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->MOVED_TO_GLOBAL:Ljava/util/HashSet;

    const-string v1, "desktop_resolution_remote"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 586
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->MOVED_TO_GLOBAL:Ljava/util/HashSet;

    const-string v1, "desktop_resolution_wfd"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 587
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 563
    invoke-direct {p0}, Lcom/motorola/android/provider/MotorolaSettings$NameValueTable;-><init>()V

    return-void
.end method

.method public static getFloat(Landroid/content/ContentResolver;Ljava/lang/String;)F
    .registers 3
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 879
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)F

    move-result v0

    return v0
.end method

.method public static getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # F

    .line 845
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;FI)F

    move-result v0

    return v0
.end method

.method public static getFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;FI)F
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # F
    .param p3, "userHandle"    # I

    .line 853
    invoke-static {p0, p1, p3}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 855
    .local v0, "v":Ljava/lang/String;
    if-eqz v0, :cond_d

    :try_start_6
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_e

    .line 856
    :catch_b
    move-exception v1

    .line 857
    .local v1, "e":Ljava/lang/NumberFormatException;
    return p2

    .line 855
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_d
    move v1, p2

    :goto_e
    return v1
.end method

.method public static getFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)F
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userHandle"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 887
    invoke-static {p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 888
    .local v0, "v":Ljava/lang/String;
    if-eqz v0, :cond_12

    .line 892
    :try_start_6
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_a} :catch_b

    return v1

    .line 893
    :catch_b
    move-exception v1

    .line 894
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;

    invoke-direct {v2, p1}, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 889
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_12
    new-instance v1, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;

    invoke-direct {v1, p1}, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    .registers 3
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 699
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # I

    .line 666
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userHandle"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 707
    invoke-static {p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 709
    .local v0, "v":Ljava/lang/String;
    :try_start_4
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_8} :catch_9

    return v1

    .line 710
    :catch_9
    move-exception v1

    .line 711
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;

    invoke-direct {v2, p1}, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # I
    .param p3, "userHandle"    # I

    .line 673
    invoke-static {p0, p1, p3}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 675
    .local v0, "v":Ljava/lang/String;
    if-eqz v0, :cond_d

    :try_start_6
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_e

    .line 676
    :catch_b
    move-exception v1

    .line 677
    .local v1, "e":Ljava/lang/NumberFormatException;
    return p2

    .line 675
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_d
    move v1, p2

    :goto_e
    return v1
.end method

.method public static getLong(Landroid/content/ContentResolver;Ljava/lang/String;)J
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 790
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # J

    .line 754
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;JI)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)J
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userHandle"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;
        }
    .end annotation

    .line 798
    invoke-static {p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 800
    .local v0, "valString":Ljava/lang/String;
    :try_start_4
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_8} :catch_9

    return-wide v1

    .line 801
    :catch_9
    move-exception v1

    .line 802
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;

    invoke-direct {v2, p1}, Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static getLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;JI)J
    .registers 9
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "def"    # J
    .param p4, "userHandle"    # I

    .line 762
    invoke-static {p0, p1, p4}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 765
    .local v0, "valString":Ljava/lang/String;
    if-eqz v0, :cond_e

    :try_start_6
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_a} :catch_b

    goto :goto_f

    .line 766
    :catch_b
    move-exception v1

    .line 767
    .local v1, "e":Ljava/lang/NumberFormatException;
    move-wide v2, p2

    .local v2, "value":J
    goto :goto_11

    .line 765
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .end local v2    # "value":J
    :cond_e
    move-wide v1, p2

    :goto_f
    move-wide v2, v1

    .line 768
    .restart local v2    # "value":J
    nop

    .line 769
    :goto_11
    return-wide v2
.end method

.method public static getMovedToGlobalSettings(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 593
    .local p0, "outKeySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->MOVED_TO_GLOBAL:Ljava/util/HashSet;

    invoke-interface {p0, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 594
    return-void
.end method

.method public static getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "resolver"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;

    .line 605
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;
    .registers 4
    .param p0, "resolver"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "userHandle"    # I

    .line 613
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->sNameValueCache:Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;

    invoke-virtual {v0, p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUriFor(Ljava/lang/String;)Landroid/net/Uri;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 648
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p0}, Lcom/motorola/android/provider/MotorolaSettings$NameValueTable;->getUriFor(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # F

    .line 912
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->putFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;FI)Z

    move-result v0

    return v0
.end method

.method public static putFloatForUser(Landroid/content/ContentResolver;Ljava/lang/String;FI)Z
    .registers 5
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # F
    .param p3, "userHandle"    # I

    .line 920
    invoke-static {p2}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0, p3}, Lcom/motorola/android/provider/MotorolaSettings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public static putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    .registers 4
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 729
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    move-result v0

    return v0
.end method

.method public static putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z
    .registers 5
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # I
    .param p3, "userHandle"    # I

    .line 737
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0, p3}, Lcom/motorola/android/provider/MotorolaSettings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public static putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z
    .registers 5
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J

    .line 820
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->putLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;JI)Z

    move-result v0

    return v0
.end method

.method public static putLongForUser(Landroid/content/ContentResolver;Ljava/lang/String;JI)Z
    .registers 6
    .param p0, "cr"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # J
    .param p4, "userHandle"    # I

    .line 828
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0, p4}, Lcom/motorola/android/provider/MotorolaSettings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public static putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p0, "resolver"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 625
    invoke-virtual {p0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/android/provider/MotorolaSettings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public static putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 11
    .param p0, "resolver"    # Landroid/content/ContentResolver;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "userHandle"    # I

    .line 637
    sget-object v0, Lcom/motorola/android/provider/MotorolaSettings$System;->sNameValueCache:Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Lcom/motorola/android/provider/MotorolaSettings$NameValueCache;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)Z

    move-result v0

    return v0
.end method
