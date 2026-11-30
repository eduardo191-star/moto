.class public Lcom/moto/feature/EMEAFeature;
.super Ljava/lang/Object;
.source "EMEAFeature.java"


# static fields
.field static final blacklist DEBUG:Z

.field public static final blacklist MOTO_EMEA_FEATURE_4532:Z

.field public static final blacklist MOTO_EMEA_FEATURE_4827:Z

.field public static final blacklist MOTO_EMEA_FEATURE_5514:Z

.field public static final blacklist MOTO_EMEA_FEATURE_5533:Z

.field public static final blacklist MOTO_EMEA_FEATURE_5534:Z

.field public static final blacklist MOTO_EMEA_FEATURE_556:Z

.field public static final blacklist MOTO_EMEA_FEATURE_5599:Z

.field public static final blacklist MOTO_EMEA_FEATURE_5609:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6186:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6276:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6277:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6444:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6582:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6842:Z

.field public static final blacklist MOTO_EMEA_FEATURE_6907:Z

.field public static final blacklist MOTO_EMEA_FEATURE_7767:Z

.field public static final blacklist MOTO_EMEA_FEATURE_905:Z

.field public static final blacklist MOTO_EMEA_FEATURE_BATTERY_INFO:Z

.field public static final blacklist MOTO_EMEA_FEATURE_ORANGE:Z

.field public static final blacklist MOTO_EMEA_FEATURE_OVERCHARGE_PROTECTION:Z

.field public static final blacklist MOTO_EMEA_FEATURE_SIM_PIN_LOCK_7751:Z

.field public static final blacklist MOTO_EMEA_FEATURE_SIM_SLOT_CONTROL_7751:Z

.field public static final blacklist MOTO_EMEA_FEATURE_TETHERING_AUTO_SHUTOFF_TIMER:Z

.field static final blacklist TAG:Ljava/lang/String; = "EMEAFeature"

.field static final blacklist persist_key_prefix:Ljava/lang/String; = "persist."

.field static final blacklist persist_key_prefix_regex:Ljava/lang/String; = "persist\\."

.field static final blacklist ro_key_prefix:Ljava/lang/String; = "ro."

.field static final blacklist ro_key_prefix_regex:Ljava/lang/String; = "ro\\."


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 11
    const-string v0, "persist.attfeature.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->DEBUG:Z

    .line 14
    const-string v0, "ro.moto.emea.feature.5533"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_5533:Z

    .line 21
    const-string v0, "ro.moto.emea.feature.5534"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_5534:Z

    .line 26
    nop

    .line 27
    const-string v0, "ro.moto.emea.feature.6186"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6186:Z

    .line 30
    nop

    .line 31
    const-string v0, "ro.moto.emea.feature.6582"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6582:Z

    .line 34
    nop

    .line 35
    const-string v0, "ro.moto.emea.feature.7767"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_7767:Z

    .line 38
    const-string v0, "ro.moto.emea.feature.6276"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6276:Z

    .line 41
    const-string v0, "ro.moto.emea.feature.4532"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_4532:Z

    .line 44
    const-string v0, "ro.moto.emea.feature.6907"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6907:Z

    .line 47
    const-string v0, "ro.moto.emea.feature.6277"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6277:Z

    .line 50
    const-string v0, "ro.moto.emea.feature.5599"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_5599:Z

    .line 54
    const-string v0, "ro.moto.emea.feature.6444"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6444:Z

    .line 57
    const-string v0, "ro.moto.emea.feature.905"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_905:Z

    .line 60
    const-string v0, "ro.moto.emea.sim.pin.lock.feature.7751"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_SIM_PIN_LOCK_7751:Z

    .line 63
    const-string v0, "ro.moto.emea.sim.slot.control.feature.7751"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_SIM_SLOT_CONTROL_7751:Z

    .line 67
    const-string v0, "ro.moto.emea.feature.4827"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_4827:Z

    .line 70
    const-string v0, "ro.moto.emea.feature.5609"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_5609:Z

    .line 73
    const-string v0, "ro.moto.emea.feature.5514"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_5514:Z

    .line 77
    const-string v0, "ro.moto.emea.feature.6842"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_6842:Z

    .line 81
    const-string v0, "ro.moto.emea.feature.556"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_556:Z

    .line 85
    const-string v0, "ro.moto.emea.feature.overcharge_protection"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_OVERCHARGE_PROTECTION:Z

    .line 87
    const-string v0, "ro.moto.emea.feature.battery_info"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_BATTERY_INFO:Z

    .line 89
    const-string v0, "ro.moto.emea.feature.tethering_auto_shutoff_timer"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_TETHERING_AUTO_SHUTOFF_TIMER:Z

    .line 93
    const-string v0, "ro.moto.emea.feature.orange"

    invoke-static {v0, v1}, Lcom/moto/feature/EMEAFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/EMEAFeature;->MOTO_EMEA_FEATURE_ORANGE:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist getBoolean(Ljava/lang/String;Z)Z
    .registers 10
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 103
    const-string v0, "EMEAFeature"

    const/4 v1, 0x0

    .line 104
    .local v1, "ro_key":Ljava/lang/String;
    const/4 v2, 0x0

    .line 105
    .local v2, "persist_key":Ljava/lang/String;
    const/4 v3, 0x0

    .line 107
    .local v3, "return_value":Z
    const-string v4, "ro."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "persist\\."

    const-string v7, "ro\\."

    if-eqz v5, :cond_17

    .line 109
    move-object v1, p0

    .line 110
    invoke-virtual {p0, v7, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_47

    .line 111
    :cond_17
    const-string v5, "persist."

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 113
    move-object v2, p0

    .line 114
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_47

    .line 117
    :cond_25
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 118
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 123
    :goto_47
    :try_start_47
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_57

    .line 125
    invoke-static {v1, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    move v3, v4

    goto :goto_5c

    .line 128
    :cond_57
    invoke-static {v2, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_5b} :catch_5d

    move v3, v4

    .line 133
    :goto_5c
    goto :goto_75

    .line 130
    :catch_5d
    move-exception v4

    .line 131
    .local v4, "e":Ljava/lang/Exception;
    move v3, p1

    .line 132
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

    .line 135
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_75
    sget-boolean v4, Lcom/moto/feature/EMEAFeature;->DEBUG:Z

    if-eqz v4, :cond_b3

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

    .line 137
    :cond_b3
    return v3
.end method
