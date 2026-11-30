.class public Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;
.super Ljava/lang/Object;
.source "DeviceConfigBootstrapValues.java"


# instance fields
.field private final defaultValuesPath:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$PwALG5VhkoWod6AM8bzXc3kmRhU(Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->lambda$parseAndApplyBootstrapValues$0(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 41
    const-string v0, "file:///system/etc/device-config-defaults"

    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->defaultValuesPath:Ljava/lang/String;

    return-void
.end method

.method private checkIfHasAlreadyParsedBootstrapValues()Z
    .registers 3

    const/4 p0, 0x0

    .line 72
    new-array v0, p0, [Ljava/lang/String;

    const-string v1, "DeviceConfigBootstrapValues"

    invoke-static {v1, v0}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Landroid/provider/DeviceConfig$Properties;->getKeyset()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_14

    const/4 p0, 0x1

    :cond_14
    return p0
.end method

.method private getPath()Ljava/nio/file/Path;
    .registers 1

    .line 124
    iget-object p0, p0, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->defaultValuesPath:Ljava/lang/String;

    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Path;->of(Ljava/net/URI;)Ljava/nio/file/Path;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$parseAndApplyBootstrapValues$0(Ljava/lang/String;)V
    .registers 2

    .line 80
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->processLine(Ljava/lang/String;)V

    return-void
.end method

.method private parseAndApplyBootstrapValues()V
    .registers 4

    .line 78
    invoke-direct {p0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->getPath()Ljava/nio/file/Path;

    move-result-object v0

    .line 79
    invoke-static {v0}, Ljava/nio/file/Files;->lines(Ljava/nio/file/Path;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 80
    :try_start_8
    new-instance v1, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_1d

    .line 81
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V

    .line 84
    const-string v0, "processed_values"

    const-string v1, "true"

    const-string v2, "DeviceConfigBootstrapValues"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->writeToDeviceConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_1d
    move-exception p0

    if-eqz v0, :cond_28

    .line 79
    :try_start_20
    invoke-interface {v0}, Ljava/util/stream/Stream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    goto :goto_28

    :catchall_24
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_28
    :goto_28
    throw p0
.end method

.method private processLine(Ljava/lang/String;)V
    .registers 7

    const/16 v0, 0x3a

    .line 91
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 92
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-lt v0, v2, :cond_68

    const/16 v3, 0x3d

    .line 97
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x5

    if-lt v3, v4, :cond_51

    add-int/2addr v0, v2

    .line 101
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/2addr v3, v2

    .line 102
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 104
    const-string v2, "enabled"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 105
    const-string p1, "true"

    goto :goto_36

    .line 106
    :cond_2c
    const-string v2, "disabled"

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 107
    const-string p1, "false"

    .line 111
    :goto_36
    invoke-direct {p0, v1, v0, p1}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->writeToDeviceConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 109
    :cond_3a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received unexpected value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 99
    :cond_51
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unexpectedly found = at index "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 94
    :cond_68
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpectedly found : at index "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private writeToDeviceConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    const/4 p0, 0x1

    .line 116
    invoke-static {p1, p2, p3, p0}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_8

    return-void

    .line 118
    :cond_8
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to set DeviceConfig property ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public applyValuesIfNeeded()V
    .registers 3

    .line 58
    invoke-direct {p0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->getPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-interface {v0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const-string v1, "DeviceConfig"

    if-eqz v0, :cond_25

    .line 59
    invoke-direct {p0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->checkIfHasAlreadyParsedBootstrapValues()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 60
    const-string p0, "Bootstrap values already parsed, not processing again"

    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 62
    :cond_1c
    invoke-direct {p0}, Lcom/android/server/deviceconfig/DeviceConfigBootstrapValues;->parseAndApplyBootstrapValues()V

    .line 63
    const-string p0, "Parsed bootstrap values"

    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 66
    :cond_25
    const-string p0, "Bootstrap values not found"

    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
