.class public Lcom/android/server/deviceconfig/DeviceConfigInit$Lifecycle;
.super Lcom/android/server/SystemService;
.source "DeviceConfigInit.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/DeviceConfigInit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Lifecycle"
.end annotation


# instance fields
.field private mService:Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;

.field private mUnattendedRebootManager:Lcom/android/server/deviceconfig/UnattendedRebootManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 66
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-static {}, Landroid/provider/UpdatableDeviceConfigServiceReadiness;->shouldStartUpdatableService()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 70
    new-instance p1, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/deviceconfig/DeviceConfigInit$Lifecycle;->mService:Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;

    .line 71
    const-string v0, "device_config_updatable"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 73
    :cond_19
    invoke-direct {p0}, Lcom/android/server/deviceconfig/DeviceConfigInit$Lifecycle;->applyBootstrapValues()V

    return-void
.end method

.method private addAconfigFlagsFromFile(Ljava/util/Map;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/FileInputStream;->readAllBytes()[B

    move-result-object p0

    .line 149
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->parseFrom([B)Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;

    move-result-object p0

    .line 150
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flags;->getParsedFlagList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;

    .line 151
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_49

    .line 152
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 155
    :cond_49
    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getNamespace()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-virtual {p2}, Lcom/android/server/deviceconfig/internal/android/aconfig/Aconfig$parsed_flag;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_5b
    return-void
.end method

.method private applyBootstrapValues()V
    .registers 3

    .line 161
    const-string p0, "Failed to load boot overrides"

    const-string v0, "DEVICE_CONFIG_INIT"

    invoke-static {}, Lcom/android/server/deviceconfig/internal/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 163
    :try_start_a
    new-instance v1, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;

    invoke-direct {v1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;-><init>()V

    invoke-virtual {v1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->applyValuesIfNeeded()V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_12} :catch_15
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v1

    goto :goto_17

    :catch_15
    move-exception v1

    goto :goto_20

    .line 168
    :goto_17
    invoke-static {v0, p0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 165
    :goto_20
    invoke-static {v0, p0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 166
    throw v1

    :cond_24
    return-void
.end method


# virtual methods
.method public onStart()V
    .registers 7

    const/4 p0, 0x0

    .line 79
    new-array v0, p0, [Ljava/lang/String;

    .line 80
    const-string v1, "device_config_overrides"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Landroid/provider/DeviceConfig$Properties;->getNamespace()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 83
    invoke-virtual {v0, v2, v4}, Landroid/provider/DeviceConfig$Properties;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 88
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DeviceConfig sticky override is set: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DEVICE_CONFIG_INIT"

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    .line 92
    :cond_59
    const-string v0, "ConfigInfraFlags__enable_boot_notification"

    .line 93
    const-string v1, "configuration"

    invoke-static {v1, v0, p0}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 113
    const-string v0, "ConfigInfraFlags__enable_unattended_reboot"

    .line 114
    invoke-static {v1, v0, p0}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    return-void
.end method
