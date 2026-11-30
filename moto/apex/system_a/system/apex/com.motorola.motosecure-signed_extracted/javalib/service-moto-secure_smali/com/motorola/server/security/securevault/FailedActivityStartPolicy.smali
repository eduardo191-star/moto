.class Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "FailedActivityStartPolicy.java"


# direct methods
.method static bridge synthetic -$$Nest$mgetPlatformFailedActivityStartMessage(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;->getPlatformFailedActivityStartMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private getPlatformFailedActivityStartMessage()Ljava/lang/String;
    .registers 5

    .line 78
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "app_not_found"

    const-string v2, "string"

    const-string v3, "android"

    invoke-static {v0, v1, v2, v3}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 80
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v3, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationStringResource(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public handleFailedActivityStart(Landroid/content/Intent;)V
    .registers 4

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleFailedActivityStart: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 32
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;-><init>(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
