.class public final Lcom/journey/system/JourneyCustomFeature;
.super Ljava/lang/Object;
.source "JourneyCustomFeature.java"


# static fields
.field public static final blacklist ADJ_FREEZE_ENABLED:Z

.field public static final blacklist AUTO_START_ENABLED:Z

.field static final blacklist DEBUG:Z

.field private static blacklist DEFAULT_DURASPEED_CPU_TRIGGER:Z = false

.field private static blacklist DEFAULT_DURASPEED_SCREENOFF_TRIGGER:Z = false

.field public static final blacklist DELAY_RESTART_ENABLED:Z

.field public static final blacklist DISABLE_SYSTEMUI_LIGHTBAR_ANIMATE:Z = true

.field public static final blacklist DISABLE_SYSTEMUI_SCREEN_DECORATIONS:Z = false

.field public static final blacklist ENABLE_AMS_AUTOSTART_OPT:Z = true

.field private static final blacklist PROP_DURASPEED_CPU_TRIGGER:Ljava/lang/String; = "persist.sys.duraspeed.cpu_trigger"

.field private static final blacklist PROP_DURASPEED_SCREENOFF_TRIGGER:Ljava/lang/String; = "persist.sys.duraspeed.screenoff_trigger"

.field public static final blacklist RECENT_APPOPSMANAGER_ENABLED:Z

.field public static final blacklist RECENT_FORCESTOP_ENABLED:Z

.field static final blacklist TAG:Ljava/lang/String; = "JourneyCustomFeature"

.field public static final blacklist THERMAL_POLICY_SWITCH_ENABLED:Z

.field static final blacklist journey_key_prefix:Ljava/lang/String; = "journey."

.field static final blacklist persist_key_prefix:Ljava/lang/String; = "persist."

.field static final blacklist persist_key_prefix_regex:Ljava/lang/String; = "persist\\."

.field static final blacklist ro_key_prefix:Ljava/lang/String; = "ro."

.field static final blacklist ro_key_prefix_regex:Ljava/lang/String; = "ro\\."


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 15
    const-class v0, Lcom/journey/system/JourneyCustomFeature;

    invoke-static {v0}, Lcom/journey/system/JourneyDebugFeature;->DEBUG_BY_CLASS_NAME(Ljava/lang/Class;)Z

    move-result v0

    sput-boolean v0, Lcom/journey/system/JourneyCustomFeature;->DEBUG:Z

    .line 24
    const/4 v0, 0x1

    sput-boolean v0, Lcom/journey/system/JourneyCustomFeature;->DEFAULT_DURASPEED_CPU_TRIGGER:Z

    .line 26
    sput-boolean v0, Lcom/journey/system/JourneyCustomFeature;->DEFAULT_DURASPEED_SCREENOFF_TRIGGER:Z

    .line 40
    nop

    .line 41
    const-string v1, "persist.sys.thermal_policy_switch.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/journey/system/JourneyCustomFeature;->THERMAL_POLICY_SWITCH_ENABLED:Z

    .line 45
    nop

    .line 46
    const-string v1, "persist.sys.auto_start.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/journey/system/JourneyCustomFeature;->AUTO_START_ENABLED:Z

    .line 48
    nop

    .line 49
    const-string v1, "persist.sys.delay_restart.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/journey/system/JourneyCustomFeature;->DELAY_RESTART_ENABLED:Z

    .line 51
    nop

    .line 52
    const-string v1, "persist.sys.adj_freeze.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/journey/system/JourneyCustomFeature;->ADJ_FREEZE_ENABLED:Z

    .line 54
    nop

    .line 55
    const-string v1, "persist.sys.app_opsmanager.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/journey/system/JourneyCustomFeature;->RECENT_APPOPSMANAGER_ENABLED:Z

    .line 57
    nop

    .line 58
    const-string v1, "persist.sys.recent_forcestop.enabled"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/journey/system/JourneyCustomFeature;->RECENT_FORCESTOP_ENABLED:Z

    .line 57
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getBoolean(Ljava/lang/String;Z)Z
    .registers 10
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 79
    const-string v0, "JourneyCustomFeature"

    const/4 v1, 0x0

    .line 80
    .local v1, "ro_key":Ljava/lang/String;
    const/4 v2, 0x0

    .line 81
    .local v2, "persist_key":Ljava/lang/String;
    const/4 v3, 0x0

    .line 83
    .local v3, "return_value":Z
    const-string v4, "journey."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 90
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 91
    const-string v4, "_"

    const-string v5, "."

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 94
    :cond_19
    const-string v4, "ro."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "persist\\."

    const-string v7, "ro\\."

    if-eqz v5, :cond_2b

    .line 96
    move-object v1, p0

    .line 97
    invoke-virtual {p0, v7, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5b

    .line 98
    :cond_2b
    const-string v5, "persist."

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_39

    .line 100
    move-object v2, p0

    .line 101
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b

    .line 104
    :cond_39
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 105
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 110
    :goto_5b
    :try_start_5b
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6b

    .line 112
    invoke-static {v1, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    move v3, v4

    goto :goto_70

    .line 115
    :cond_6b
    invoke-static {v2, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_6f} :catch_71

    move v3, v4

    .line 120
    :goto_70
    goto :goto_89

    .line 117
    :catch_71
    move-exception v4

    .line 118
    .local v4, "e":Ljava/lang/Exception;
    move v3, p1

    .line 119
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getBoolean "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_89
    sget-boolean v4, Lcom/journey/system/JourneyCustomFeature;->DEBUG:Z

    if-eqz v4, :cond_c7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ro_key: ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] persist_key: ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] default_value : ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] return_value: ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_c7
    return v3
.end method

.method public static blacklist isDuraSpeedCpuTriggerEnable()Z
    .registers 2

    .line 61
    const-string v0, "persist.sys.duraspeed.cpu_trigger"

    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->DEFAULT_DURASPEED_CPU_TRIGGER:Z

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist isDuraSpeedScreenOffTriggerEnable()Z
    .registers 2

    .line 65
    const-string v0, "persist.sys.duraspeed.screenoff_trigger"

    sget-boolean v1, Lcom/journey/system/JourneyCustomFeature;->DEFAULT_DURASPEED_SCREENOFF_TRIGGER:Z

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist setDuraSpeedCpuTrigger(Z)V
    .registers 3
    .param p0, "enable"    # Z

    .line 69
    const-string v0, "persist.sys.duraspeed.cpu_trigger"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method public static blacklist setDuraSpeedScreenOffTrigger(Z)V
    .registers 3
    .param p0, "enable"    # Z

    .line 73
    const-string v0, "persist.sys.duraspeed.screenoff_trigger"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    return-void
.end method
