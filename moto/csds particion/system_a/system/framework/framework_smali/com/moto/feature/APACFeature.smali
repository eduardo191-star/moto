.class public Lcom/moto/feature/APACFeature;
.super Ljava/lang/Object;
.source "APACFeature.java"


# static fields
.field static final blacklist DEBUG:Z

.field public static final blacklist MOTO_APAC_FEATURE_23788:Z

.field public static final blacklist MOTO_APAC_FEATURE_4635:Z

.field public static final blacklist MOTO_APAC_FEATURE_7989:Z

.field public static final blacklist MOTO_APAC_FEATURE_8121:Z

.field public static final blacklist MOTO_APAC_FEATURE_8269:Z

.field public static final blacklist MOTO_APAC_FEATURE_BATTERY_HEALTH_LEVEL:Z

.field static final blacklist TAG:Ljava/lang/String; = "APACFeature"

.field static final blacklist persist_key_prefix:Ljava/lang/String; = "persist."

.field static final blacklist persist_key_prefix_regex:Ljava/lang/String; = "persist\\."

.field static final blacklist ro_key_prefix:Ljava/lang/String; = "ro."

.field static final blacklist ro_key_prefix_regex:Ljava/lang/String; = "ro\\."


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 11
    const-string v0, "persist.apacfeature.debug"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->DEBUG:Z

    .line 19
    nop

    .line 20
    const-string v0, "ro.moto.apac.feature.8121"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_8121:Z

    .line 23
    nop

    .line 24
    const-string v0, "ro.moto.apac.feature.4635"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_4635:Z

    .line 28
    nop

    .line 29
    const-string v0, "ro.moto.apac.feature.23788"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_23788:Z

    .line 32
    nop

    .line 33
    const-string v0, "ro.moto.apac.feature.8269"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_8269:Z

    .line 37
    const-string v0, "ro.moto.apac.feature.7989"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_7989:Z

    .line 42
    const-string v0, "ro.moto.apac.feature.health_level"

    invoke-static {v0, v1}, Lcom/moto/feature/APACFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/moto/feature/APACFeature;->MOTO_APAC_FEATURE_BATTERY_HEALTH_LEVEL:Z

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

    .line 47
    const-string v0, "APACFeature"

    const/4 v1, 0x0

    .line 48
    .local v1, "ro_key":Ljava/lang/String;
    const/4 v2, 0x0

    .line 49
    .local v2, "persist_key":Ljava/lang/String;
    const/4 v3, 0x0

    .line 51
    .local v3, "return_value":Z
    const-string v4, "ro."

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "persist\\."

    const-string v7, "ro\\."

    if-eqz v5, :cond_17

    .line 53
    move-object v1, p0

    .line 54
    invoke-virtual {p0, v7, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_47

    .line 55
    :cond_17
    const-string v5, "persist."

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 57
    move-object v2, p0

    .line 58
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_47

    .line 61
    :cond_25
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 62
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 67
    :goto_47
    :try_start_47
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_57

    .line 69
    invoke-static {v1, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    move v3, v4

    goto :goto_5c

    .line 72
    :cond_57
    invoke-static {v2, p1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_5b} :catch_5d

    move v3, v4

    .line 77
    :goto_5c
    goto :goto_75

    .line 74
    :catch_5d
    move-exception v4

    .line 75
    .local v4, "e":Ljava/lang/Exception;
    move v3, p1

    .line 76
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

    .line 79
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_75
    sget-boolean v4, Lcom/moto/feature/APACFeature;->DEBUG:Z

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

    .line 81
    :cond_b3
    return v3
.end method
