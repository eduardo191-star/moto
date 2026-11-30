.class public Lcom/moto/feature/LATAMFeature;
.super Ljava/lang/Object;
.source "LATAMFeature.java"


# static fields
.field static final blacklist DEBUG:Z

.field public static final blacklist MOTO_LATAM_FEATURE_138:Z

.field public static final blacklist MOTO_LATAM_FEATURE_1864:Z

.field public static final blacklist MOTO_LATAM_FEATURE_2072:Z

.field public static final blacklist MOTO_LATAM_FEATURE_3040:Z

.field public static final blacklist MOTO_LATAM_FEATURE_3053:Z

.field public static final blacklist MOTO_LATAM_FEATURE_3054:Z

.field public static final blacklist MOTO_LATAM_FEATURE_3196:Z

.field public static final blacklist MOTO_LATAM_FEATURE_4028:Z

.field public static final blacklist MOTO_LATAM_FEATURE_4562:Z

.field public static final blacklist MOTO_LATAM_FEATURE_5137:Z

.field public static final blacklist MOTO_LATAM_FEATURE_5203:Z

.field public static final blacklist MOTO_LATAM_FEATURE_5223:Z

.field public static final blacklist MOTO_LATAM_FEATURE_541:Z

.field public static final blacklist MOTO_LATAM_FEATURE_5609:Z

.field public static final blacklist MOTO_LATAM_FEATURE_6788:Z

.field public static final blacklist MOTO_LATAM_FEATURE_6833:Z

.field public static final blacklist MOTO_LATAM_FEATURE_7640:Z

.field public static final blacklist MOTO_LATAM_FEATURE_905:Z

.field public static final blacklist MOTO_LATAM_FEATURE_DEVICE_HARDWARE_VERSION:Z

.field public static final blacklist MOTO_LATAM_FEATURE_DIGITALTURBINEAMX:Z

.field public static final blacklist MOTO_LATAM_PAYJOY:Z

.field static final blacklist TAG:Ljava/lang/String; = "LATAMFeature"

.field static final blacklist persist_key_prefix:Ljava/lang/String; = "persist."

.field static final blacklist persist_key_prefix_regex:Ljava/lang/String; = "persist\\."

.field static final blacklist ro_key_prefix:Ljava/lang/String; = "ro."

.field static final blacklist ro_key_prefix_regex:Ljava/lang/String; = "ro\\."


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 12
    const-string v0, "persist.latamfeature.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->DEBUG:Z

    .line 17
    const-string v0, "ro.moto.latam.feature.2072"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_2072:Z

    .line 20
    const-string v0, "ro.moto.latam.feature.138"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_138:Z

    .line 23
    const-string v0, "ro.moto.latam.feature.5223"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_5223:Z

    .line 27
    const-string v0, "ro.moto.latam.feature.541"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_541:Z

    .line 31
    const-string v0, "ro.moto.latam.feature.3040"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_3040:Z

    .line 35
    const-string v0, "ro.moto.latam.feature.3054"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_3054:Z

    .line 39
    const-string v0, "ro.moto.latam.feature.6788"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_6788:Z

    .line 43
    const-string v0, "ro.moto.latam.feature.4028"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_4028:Z

    .line 46
    const-string v0, "ro.moto.latam.feature.4562"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_4562:Z

    .line 49
    const-string v0, "ro.moto.latam.feature.5137"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_5137:Z

    .line 52
    const-string v0, "ro.moto.latam.feature.5203"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_5203:Z

    .line 55
    const-string v0, "ro.moto.latam.feature.7640"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_7640:Z

    .line 58
    const-string v0, "ro.moto.latam.feature.905"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_905:Z

    .line 61
    const-string v0, "ro.moto.latam.feature.1864"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_1864:Z

    .line 64
    const-string v0, "ro.moto.latam.feature.3053"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_3053:Z

    .line 69
    const-string v0, "ro.moto.latam.feature.5609"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_5609:Z

    .line 72
    const-string v0, "ro.moto.latam.feature.3196"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_3196:Z

    .line 75
    const-string v0, "ro.moto.latam.feature.digitalturbineamx"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_DIGITALTURBINEAMX:Z

    .line 78
    const-string v0, "ro.moto.latam.feature.6833"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_6833:Z

    .line 82
    const-string v0, "ro.moto.feature.payjoy"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-static {}, Lcom/moto/feature/Carrier;->isPayJoy_Region()Z

    move-result v0

    if-eqz v0, :cond_b1

    const/4 v0, 0x1

    goto :goto_b2

    :cond_b1
    move v0, v1

    :goto_b2
    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_PAYJOY:Z

    .line 87
    const-string v0, "ro.moto.latam.feature.device_hardware_version"

    invoke-static {v0, v1}, Lcom/moto/feature/LATAMFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/LATAMFeature;->MOTO_LATAM_FEATURE_DEVICE_HARDWARE_VERSION:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist getBoolean(Ljava/lang/String;Z)Z
    .registers 10
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "default_value"    # Z

    .line 97
    const-string v0, "LATAMFeature"

    const/4 v1, 0x0

    .line 98
    .local v1, "ro_key":Ljava/lang/String;
    const/4 v2, 0x0

    .line 99
    .local v2, "persist_key":Ljava/lang/String;
    const/4 v3, 0x0

    .line 101
    .local v3, "return_value":Z
    const-string v4, "ro."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "persist\\."

    const-string v7, "ro\\."

    if-eqz v5, :cond_17

    .line 103
    move-object v1, p0

    .line 104
    invoke-virtual {p0, v7, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_47

    .line 105
    :cond_17
    const-string v5, "persist."

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 107
    move-object v2, p0

    .line 108
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_47

    .line 111
    :cond_25
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 112
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 117
    :goto_47
    :try_start_47
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_57

    .line 119
    invoke-static {v1, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    move v3, v4

    goto :goto_5c

    .line 122
    :cond_57
    invoke-static {v2, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_5b} :catch_5d

    move v3, v4

    .line 127
    :goto_5c
    goto :goto_75

    .line 124
    :catch_5d
    move-exception v4

    .line 125
    .local v4, "e":Ljava/lang/Exception;
    move v3, p1

    .line 126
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

    .line 129
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_75
    sget-boolean v4, Lcom/moto/feature/LATAMFeature;->DEBUG:Z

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

    .line 131
    :cond_b3
    return v3
.end method
