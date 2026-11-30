.class public abstract Lcom/android/adservices/service/CommonDebugFlags;
.super Ljava/lang/Object;
.source "CommonDebugFlags.java"


# static fields
.field static final DEFAULT_ADSERVICES_SHELL_COMMAND_ENABLED:Z = false

.field static final DUMP_EQUALS:Ljava/lang/String; = " = "

.field static final DUMP_PREFIX:Ljava/lang/String; = "  "


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getSystemPropertyName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "debug.adservices."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAdServicesShellCommandEnabled()Z
    .registers 3

    .line 50
    const-string v0, "adservices_shell_command_enabled"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/adservices/service/CommonDebugFlags;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method protected getBoolean(Ljava/lang/String;Z)Z
    .registers 3

    .line 56
    invoke-static {p1}, Lcom/android/adservices/service/CommonDebugFlags;->getSystemPropertyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
